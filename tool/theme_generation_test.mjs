import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync, mkdirSync, writeFileSync, copyFileSync, mkdtempSync, rmSync} from 'node:fs';
import {resolve, dirname, join} from 'node:path';
import {tmpdir} from 'node:os';
import {spawnSync} from 'node:child_process';
import {fileURLToPath} from 'node:url';
import {validateCatalog, compileDart, compileSemanticDart} from '../theme/compile.mjs';

const app = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const read = path => readFileSync(resolve(app, path), 'utf8');
const catalog = JSON.parse(read('theme/catalog.json'));

test('both generated Dart artifacts match the validated catalog', () => {
  const valid = validateCatalog(structuredClone(catalog));
  assert.equal(compileDart(valid), read('lib/presentation/shared/foundations/theme/app_palette.dart'));
  assert.equal(compileSemanticDart(valid), read('lib/presentation/shared/foundations/tokens/app_semantic_colors.dart'));
});

test('adding an APP palette only requires catalog data', () => {
  const config = structuredClone(catalog);
  config.themes.push({...structuredClone(config.themes.find(theme => theme.id === 'appletv')), id: 'daybreak', label: 'Daybreak'});
  config.default = 'daybreak';
  validateCatalog(config);
  assert(compileDart(config).includes('static const defaultPalette = daybreak;'));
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
test('generation is APP-local, deterministic, and detects drift without writing', () => {
  const temporary = mkdtempSync(join(tmpdir(), 'opx-theme-scope-'));
  try {
    const staged = join(temporary, 'app');
    const files = ['tool/generate_themes.mjs', 'theme/compile.mjs', 'theme/catalog.json', 'lib/presentation/shared/foundations/theme/app_palette.dart', 'lib/presentation/shared/foundations/tokens/app_semantic_colors.dart'];
    for (const path of files) {mkdirSync(dirname(join(staged, path)), {recursive: true}); copyFileSync(join(app, path), join(staged, path));}
    mkdirSync(join(temporary, 'web')); writeFileSync(join(temporary, 'web/untouched'), 'outside');
    const run = (...args) => spawnSync(process.execPath, [join(staged, 'tool/generate_themes.mjs'), ...args], {encoding: 'utf8'});
    assert.equal(run('--check').status, 0);
    assert.equal(run().status, 0);
    const generated = join(staged, 'lib/presentation/shared/foundations/theme/app_palette.dart');
    const tampered = readFileSync(generated, 'utf8').replace('Dark', 'Changed'); writeFileSync(generated, tampered);
    const result = run('--check'); assert.equal(result.status, 1); assert(result.stderr.includes('app_palette.dart'));
    assert.equal(readFileSync(generated, 'utf8'), tampered);
    assert.notEqual(run('--all').status, 0);
    assert.equal(readFileSync(join(temporary, 'web/untouched'), 'utf8'), 'outside');
  } finally {rmSync(temporary, {recursive: true, force: true});}
});
