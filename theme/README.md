# APP theme ownership

This directory belongs only to the OpenPlayX APP repository. It has no dependency
on the website, documentation site, admin, Connector, Relay or API repositories.

- `catalog.json` is the single authored catalog for theme IDs, labels, brightness,
  defaults, gradients, semantic state colors and interaction opacities.
- `compile.mjs` emits the Flutter palette/semantic colors and the packaged TV
  shells' CSS tokens. Components consume semantic roles rather than theme names.
- `runtime.js` owns the installed TV APPs' preference and selector behavior.
  `player-adapter.js` mounts it in their shells; `tv-entry.js` limits activation
  in shared playback assets to the installed TV runtimes. Ordinary browser
  playback does not activate APP themes.

The default remains Dark. Existing IDs are stable because preferences persist
these values. Extra Flutter palettes use the local `themePalette` preference;
only the original system/light/dark `themeMode` values use the existing account
sync API. No server update is required for these APP themes.

## Updating themes

From the APP repository:

```sh
node tool/generate_themes.mjs
node tool/generate_themes.mjs --check
node --test tool/theme_generation_test.mjs
```

Change `catalog.json` to add a theme or adjust colors. Generation rejects invalid
IDs and unreadable text/action pairs, and updates six APP-owned artifacts.
Generated files/blocks carry a notice; do not edit them directly. `--check`
reports stale artifacts without writing anything. The generator has no cross-repo
mode and never reads or writes sibling repositories. APP CI checks artifacts and
the dependency-free Node tests; committed artifacts keep builds self-contained.

Flutter tests additionally cover contrast, restart persistence, legacy sync
compatibility, and phone/desktop/TV layouts.
