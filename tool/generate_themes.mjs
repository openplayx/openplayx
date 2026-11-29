#!/usr/bin/env node
// APP-only generation. No sibling checkout is read or written.
// Run from this repository: node tool/generate_themes.mjs [--check]
import {readFileSync, writeFileSync} from 'node:fs';
import {dirname, resolve} from 'node:path';
import {fileURLToPath} from 'node:url';
import {validateCatalog, compileStyles, compileRuntime, compileDart, compileSemanticDart} from '../theme/compile.mjs';

if (process.argv.slice(2).some(arg => arg !== '--check')) throw Error('Only --check is supported; theme generation is scoped to this APP repository.');
const app = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const read = path => readFileSync(resolve(app, path), 'utf8');
const catalog = validateCatalog(JSON.parse(read('theme/catalog.json')));
const runtime = compileRuntime(catalog, read('theme/runtime.js')) + '\n' + read('theme/player-adapter.js');
const tvRuntime = read('theme/tv-entry.js').replace('/* THEME_RUNTIME */', runtime);
const outputs = new Map();
const cssMarkers = ['/* BEGIN GENERATED THEME TOKENS */', '/* END GENERATED THEME TOKENS */'];
const jsMarkers = ['// BEGIN GENERATED THEME RUNTIME', '// END GENERATED THEME RUNTIME'];
function patch(path, markers, generated) {
  const content = outputs.get(path) ?? read(path);
  const [begin, end] = markers;
  const start = content.indexOf(begin), finish = content.indexOf(end);
  if (start < 0 || finish < start || content.indexOf(begin, start + begin.length) !== -1) throw Error(`${path}: missing or duplicate theme generation markers`);
  outputs.set(path, content.slice(0, start) + begin + '\n' + generated.trimEnd() + '\n' + content.slice(finish));
}
outputs.set('lib/ui/theme/app_palette.dart', compileDart(catalog));
outputs.set('lib/ui/tokens/app_semantic_colors.dart', compileSemanticDart(catalog));
patch('lib/capabilities/web_playback/web_playback_assets.dart', cssMarkers, compileStyles(catalog));
patch('lib/capabilities/web_playback/web_playback_assets.dart', jsMarkers, tvRuntime);
patch('lib/capabilities/web_playback/web_playback_tv_assets.dart', cssMarkers, compileStyles(catalog));
patch('webos/launcher.css', cssMarkers, compileStyles(catalog, {defaultRoot: true}));
patch('webos/launcher.js', jsMarkers, runtime);
const stale = [...outputs].filter(([path, content]) => read(path) !== content);
if (process.argv.includes('--check')) {
  if (stale.length) {
    console.error('APP theme artifacts are stale:\n' + stale.map(([path]) => path).join('\n'));
    process.exitCode = 1;
  } else console.log(`APP theme artifacts OK (${outputs.size} targets)`);
} else {
  for (const [path, content] of stale) writeFileSync(resolve(app, path), content);
  console.log(`Generated APP themes: ${stale.length} updated, ${outputs.size} targets`);
}
