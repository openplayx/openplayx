// Compile and exercise the real Dart web bridge against a simulated browser.
// Run: node tool/screen_awake_web_test.mjs (optionally set DART_BIN).
import { execFileSync } from 'node:child_process';
import { mkdtempSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';

const directory = mkdtempSync(join(tmpdir(), 'openplayx-screen-awake-'));
const implementation = new URL('../lib/capabilities/display/screen_awake_web.dart', import.meta.url).href;
const source = join(directory, 'check.dart');
const output = join(directory, 'check.js');
const harness = join(directory, 'check.cjs');
try {
  writeFileSync(source, `import 'dart:js_interop';
import ${JSON.stringify(implementation)};
@JS('check') external void check(bool result, String label);
@JS('requests') external int get requests;
@JS('releases') external int get releases;
@JS('setVisible') external void setVisible(bool value);
@JS('deny') external set deny(bool value);
@JS('hold') external set hold(bool value);
@JS('unhold') external void unhold();
Future<void> tick() => Future<void>.delayed(Duration(milliseconds: 5));
Future<void> main() async {
 final platform = ScreenAwakePlatform();
 await platform.setEnabled(true);
 await platform.setEnabled(true);
 check(requests == 1, 'deduplicates playing updates');
 await platform.setEnabled(false);
 check(releases == 1, 'pause releases');
 setVisible(false);
 await platform.setEnabled(true);
 check(requests == 1, 'hidden document cannot acquire');
 setVisible(true); await tick();
 check(requests == 2, 'visible playing document reacquires');
 setVisible(false); await tick();
 check(releases == 2, 'hiding releases');
 await platform.setEnabled(false); setVisible(true); await tick();
 check(requests == 2, 'paused document cannot reacquire on return');
 deny = true;
 try { await platform.setEnabled(true); } catch (_) {}
 deny = false;
 await platform.setEnabled(true);
 check(requests == 4, 'denial does not poison subsequent requests');
 await platform.setEnabled(false);
 hold = true;
 final pending = platform.setEnabled(true);
 await tick();
 final stopped = platform.setEnabled(false);
 unhold(); await pending; await stopped;
 check(releases == 4, 'late acquisition is released after stop');
 print('Web wake lock: 8 checks passed');
}
`);
  writeFileSync(harness, `global.self = global;
global.requests = 0; global.releases = 0; global.checks = 0;
global.deny = false; global.hold = false;
let complete;
global.unhold = () => { global.hold = false; complete(); };
const listeners = [];
global.document = {currentScript: null, scripts: [], visibilityState: 'visible', addEventListener: (_, fn) => listeners.push(fn)};
global.setVisible = visible => { document.visibilityState = visible ? 'visible' : 'hidden'; listeners.forEach(fn => fn()); };
Object.defineProperty(global, 'navigator', {value: {wakeLock: {request: async type => {
 if (type !== 'screen') throw Error('Unexpected lock type');
 global.requests++;
 if(global.deny) throw Error('denied');
 if(global.hold) await new Promise(resolve => complete = resolve);
 return {released: false, async release() { this.released = true; global.releases++; }};
}}}});
global.check = (result, label) => { if(!result) throw Error(label); global.checks++; };
process.on('exit', () => { if (global.checks !== 8) process.exitCode = 1; });
require(${JSON.stringify(output)});
`);
  execFileSync(process.env.DART_BIN || 'dart', ['--suppress-analytics', 'compile', 'js', source, '-o', output], { stdio: 'inherit' });
  execFileSync(process.execPath, [harness], { stdio: 'inherit' });
} finally {
  rmSync(directory, { recursive: true, force: true });
}
