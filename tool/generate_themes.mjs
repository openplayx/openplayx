#!/usr/bin/env node
// APP-only generation. No sibling checkout is read or written.
// Run from this repository: node tool/generate_themes.mjs [--check]
import {readFileSync, writeFileSync} from 'node:fs';
import {dirname, resolve} from 'node:path';
import {fileURLToPath} from 'node:url';
import {validateCatalog, compileDart, compileSemanticDart} from '../theme/compile.mjs';

if (process.argv.slice(2).some(arg => arg !== '--check')) throw Error('Only --check is supported; theme generation is scoped to this APP repository.');
const app = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const read = path => readFileSync(resolve(app, path), 'utf8');
const catalog = validateCatalog(JSON.parse(read('theme/catalog.json')));
const outputs = new Map();
outputs.set('lib/presentation/shared/foundations/theme/app_palette.dart', compileDart(catalog));
outputs.set('lib/presentation/shared/foundations/tokens/app_semantic_colors.dart', compileSemanticDart(catalog));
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
