import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import test from 'node:test';
import vm from 'node:vm';

const dart = readFileSync(new URL('../lib/capabilities/web_playback/web_playback_assets.dart', import.meta.url), 'utf8');
const js = dart.match(/const webPlaybackJs = r'''([\s\S]*?)''';/)[1];
test('shipped browser playback script is valid JavaScript', () => {
  assert.doesNotThrow(() => new vm.Script(js));
});
// Execute the shipped locale selection and DOM initialization, before networking.
const init = js.slice(js.indexOf('const language='), js.indexOf('let current='));
function load(language, userAgent = 'Chrome') {
  const device = {};
  const label = {dataset: {i: 'search'}};
  const document = {
    documentElement: {},
    getElementById: () => device,
    querySelectorAll: () => [label],
  };
  const context = {navigator: {language, userAgent}, document};
  vm.runInNewContext(init + '\nglobalThis.labels = strings;', context);
  return {lang: document.documentElement.lang, dir: document.documentElement.dir, device: device.value, search: label.textContent, labels: context.labels};
}

test('browser locale selects the correct Chinese script and English fallback', () => {
  for (const locale of ['zh-TW', 'zh-HK', 'zh-MO', 'zh-Hant', 'zh-Hant-CN']) {
    const page = load(locale, 'iPhone Safari');
    assert.equal(page.lang, 'zh-Hant');
    assert.equal(page.search, '搜尋');
    assert.match(page.device, /^手機/);
    assert.deepEqual(new Set(Object.keys(page.labels)), new Set(Object.keys(load('en').labels)));
  }
  for (const locale of ['zh', 'zh-CN', 'zh-SG', 'zh-Hans', 'zh-Hans-HK']) {
    const page = load(locale, 'iPad Safari');
    assert.equal(page.lang, 'zh-Hans');
    assert.equal(page.search, '搜索');
    assert.match(page.device, /^平板电脑/);
  }
  for (const locale of ['en-US', 'nl-NL']) {
    const page = load(locale);
    assert.equal(page.lang, 'en');
    assert.equal(page.search, 'Search');
    assert.match(page.device, /^Browser/);
  }
});

test('browser selects new translations and uses RTL for Arabic', () => {
  for (const [locale, lang, search] of [
    ['es-MX', 'es', 'Buscar'],
    ['fr-CA', 'fr', 'Rechercher'],
    ['de-AT', 'de', 'Suchen'],
    ['ja-JP', 'ja', '検索'],
    ['pt-BR', 'pt-BR', 'Buscar'],
    ['hi-IN', 'hi', 'खोजें'],
    ['ar-EG', 'ar', 'بحث'],
  ]) {
    const page = load(locale);
    assert.equal(page.lang, lang);
    assert.equal(page.search, search);
    assert.equal(page.dir, lang === 'ar' ? 'rtl' : 'ltr');
    assert.deepEqual(new Set(Object.keys(page.labels)), new Set(Object.keys(load('en').labels)));
  }
});
