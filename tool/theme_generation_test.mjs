import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync, mkdirSync, writeFileSync, copyFileSync, mkdtempSync, rmSync} from 'node:fs';
import {resolve, dirname, join} from 'node:path';
import {tmpdir} from 'node:os';
import {spawnSync} from 'node:child_process';
import vm from 'node:vm';
import {fileURLToPath} from 'node:url';
import {validateCatalog, metadata, compileStyles, compileRuntime, compileDart} from '../theme/compile.mjs';

const app = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const read = path => readFileSync(resolve(app, path), 'utf8');
const catalog = JSON.parse(read('theme/catalog.json'));
const runtime = read('theme/runtime.js'), adapter = read('theme/player-adapter.js'), tvEntry = read('theme/tv-entry.js');

// A small DOM boundary for the shared TV engine; no website/npm dependencies.
function boot(config = catalog, {blocked = false, legacyMedia = false, installed = true, launcher = false} = {}) {
  const elements = [], events = {}, values = new Map();
  class Element {
    constructor(tag) {this.tagName = tag.toUpperCase(); this.attrs = new Map(); this.children = []; this.className = ''; elements.push(this);}
    setAttribute(key, value) {this.attrs.set(key, value);}
    getAttribute(key) {return this.attrs.get(key) ?? null;}
    appendChild(node) {this.children.push(node);}
    set textContent(value) {this.text = value; this.children = [];}
    get textContent() {return this.text;}
    matches() {return this.attrs.has('data-theme-toggle');}
  }
  const root = new Element('html'), main = new Element('main');
  const classes = new Set();
  root.classList = {toggle(name, active) {if (active) classes.add(name); else classes.delete(name);}};
  const document = {
    documentElement: root,
    querySelectorAll: () => elements.filter(element => element.matches()),
    querySelector: selector => selector === 'main' ? main : null,
    createElement: tag => new Element(tag), addEventListener: (name, listener) => events[name] = listener,
  };
  const media = {matches: false};
  media[legacyMedia ? 'addListener' : 'addEventListener'] = (...args) => media.change = args.at(-1);
  const windowEvents = {};
  const window = {matchMedia: () => media, addEventListener: (name, listener) => windowEvents[name] = listener};
  if (installed) window.opxTvClient = {};
  const localStorage = {
    getItem(key) {if (blocked) throw Error('denied'); return values.get(key) ?? null;},
    setItem(key, value) {if (blocked) throw Error('denied'); values.set(key, value);},
  };
  const engine = compileRuntime(config, runtime) + adapter;
  vm.runInNewContext(launcher ? engine : tvEntry.replace('/* THEME_RUNTIME */', engine), {
    window, document, localStorage, location: {search: ''}, URLSearchParams, navigator: {userAgent: 'Desktop browser'},
  });
  return {window, root, classes, media, events, windowEvents, values, selector: () => elements.find(element => element.tagName === 'SELECT')};
}

test('adding an APP palette only requires catalog data', () => {
  const config = structuredClone(catalog);
  config.themes.push({...structuredClone(config.themes.find(theme => theme.id === 'appletv')), id: 'daybreak', label: 'Daybreak'});
  config.default = 'daybreak';
  validateCatalog(config);
  assert(compileStyles(config).includes('html[data-opx-theme="daybreak"]'));
  assert(compileDart(config).includes('static const defaultPalette = daybreak;'));
  assert(metadata(config).themes.daybreak);
  const state = boot(config);
  assert.equal(state.root.getAttribute('data-opx-theme'), 'daybreak');
  assert.equal(state.classes.has('dark'), false);
  assert.equal(state.selector().value, 'daybreak');
});
test('invalid, duplicate and unreadable palettes fail generation', () => {
  for (const mutate of [
    config => config.themes.push(structuredClone(config.themes[0])),
    config => config.default = 'missing',
    config => config.system.light = 'dark',
    config => config.themes[0].colors.foreground = config.themes[0].colors.background,
    config => config.themes[0].colors.primaryForeground = config.themes[0].colors.primary,
  ]) {
    const config = structuredClone(catalog); mutate(config);
    assert.throws(() => validateCatalog(config));
  }
});
test('ordinary browser playback does not get APP themes or a theme selector', () => {
  const state = boot(catalog, {installed: false});
  assert.equal(state.window.opxTheme, undefined);
  assert.equal(state.root.getAttribute('data-opx-theme'), null);
  assert.equal(state.selector(), undefined);
  assert(!compileStyles(catalog).includes(':root'));
});
test('the installed launcher uses the shared engine and has a first-paint default', () => {
  const state = boot(catalog, {launcher: true, installed: false});
  assert.equal(state.root.getAttribute('data-opx-theme'), 'dark');
  assert(compileStyles(catalog, {defaultRoot: true}).includes(':root'));
});
test('TV themes handle denied storage and legacy media listeners', () => {
  const state = boot(catalog, {blocked: true, legacyMedia: true});
  state.window.opxTheme.set('appletv');
  assert.equal(state.root.getAttribute('data-opx-theme'), 'appletv');
  state.window.opxTheme.set('system');
  state.media.matches = true; state.media.change();
  assert.equal(state.root.getAttribute('data-opx-theme'), 'dark');
});
test('cross-tab updates and subscriptions use one preference engine', () => {
  const state = boot(), received = [];
  const unsubscribe = state.window.opxTheme.subscribe(value => received.push(value.brightness));
  state.window.opxTheme.set('appletv');
  unsubscribe(); state.window.opxTheme.set('wmc');
  assert.deepEqual(received, ['dark', 'light']);
  state.values.set('opx-theme', 'light');
  state.windowEvents.storage({key: 'opx-theme'});
  assert.equal(state.root.getAttribute('data-opx-theme'), 'light');
});
test('all stylesheet aliases refer to generated semantic roles', () => {
  const css = compileStyles(catalog);
  const defined = new Set([...css.matchAll(/(--opx-theme-[a-z-]+):/g)].map(match => match[1]));
  for (const [, name] of css.matchAll(/var\((--opx-theme-[a-z-]+)\)/g)) assert(defined.has(name), name);
});
test('generation is APP-local, deterministic, and detects drift without writing', () => {
  const temporary = mkdtempSync(join(tmpdir(), 'opx-theme-scope-'));
  try {
    const staged = join(temporary, 'app');
    const files = ['tool/generate_themes.mjs', 'theme/compile.mjs', 'theme/catalog.json', 'theme/runtime.js', 'theme/player-adapter.js', 'theme/tv-entry.js', 'lib/ui/theme/app_palette.dart', 'lib/ui/tokens/app_semantic_colors.dart', 'lib/capabilities/web_playback/web_playback_assets.dart', 'lib/capabilities/web_playback/web_playback_tv_assets.dart', 'webos/launcher.css', 'webos/launcher.js'];
    for (const path of files) {mkdirSync(dirname(join(staged, path)), {recursive: true}); copyFileSync(join(app, path), join(staged, path));}
    mkdirSync(join(temporary, 'web')); writeFileSync(join(temporary, 'web/untouched'), 'outside');
    const run = (...args) => spawnSync(process.execPath, [join(staged, 'tool/generate_themes.mjs'), ...args], {encoding: 'utf8'});
    assert.equal(run('--check').status, 0);
    assert.equal(run().status, 0);
    const generated = join(staged, 'lib/ui/theme/app_palette.dart');
    const tampered = readFileSync(generated, 'utf8').replace('Dark', 'Changed'); writeFileSync(generated, tampered);
    const result = run('--check'); assert.equal(result.status, 1); assert(result.stderr.includes('app_palette.dart'));
    assert.equal(readFileSync(generated, 'utf8'), tampered);
    assert.notEqual(run('--all').status, 0);
    assert.equal(readFileSync(join(temporary, 'web/untouched'), 'utf8'), 'outside');
  } finally {rmSync(temporary, {recursive: true, force: true});}
});
