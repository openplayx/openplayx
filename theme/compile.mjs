// Pure compiler: no filesystem access. All targets derive from catalog.json.
import assert from 'node:assert/strict';

export const colorRoles = ['background', 'panel', 'border', 'foreground', 'muted', 'primary', 'primaryForeground', 'destructive', 'destructiveForeground', 'success', 'successSurface', 'warning', 'warningSurface', 'info', 'infoSurface'];
const semanticRoles = ['success', 'successSurface', 'warning', 'warningSurface', 'info', 'infoSurface'];
const kebab = key => key.replace(/[A-Z]/g, value => '-' + value.toLowerCase());
const dartColor = hex => `Color(0x${(hex.length === 7 ? 'ff' + hex.slice(1) : hex.slice(1)).toUpperCase()})`;
const quote = value => JSON.stringify(value).replace(/\$/g, '\\$');
export const generatedNotice = 'Generated from theme/catalog.json. Run node tool/generate_themes.mjs; do not edit.';

export function contrast(a, b) {
  const luminance = hex => {
    const channels = hex.slice(1).match(/../g).map(value => parseInt(value, 16) / 255).map(value => value <= .04045 ? value / 12.92 : ((value + .055) / 1.055) ** 2.4);
    return channels[0] * .2126 + channels[1] * .7152 + channels[2] * .0722;
  };
  const x = luminance(a), y = luminance(b);
  return (Math.max(x, y) + .05) / (Math.min(x, y) + .05);
}

export function validateCatalog(catalog) {
  assert.equal(catalog.version, 1, 'Unsupported theme schema');
  const reserved = new Set('assert break case catch class const continue default do else enum extends false final finally for if in is new null rethrow return super switch this throw true try var void while with values name index'.split(' '));
  const ids = catalog.themes.map(theme => theme.id);
  assert.equal(new Set(ids).size, ids.length, 'Duplicate theme ID');
  assert(ids.includes(catalog.default), 'Default theme must exist');
  assert(/^[a-z][a-z0-9]*$/.test(catalog.system.id) && !reserved.has(catalog.system.id), 'Invalid system preference ID');
  assert.equal(catalog.system.id, 'system', 'The persisted system preference ID is stable');
  assert(!ids.includes(catalog.system.id), 'System is a preference, not a palette');
  for (const brightness of ['light', 'dark']) {
    assert.equal(catalog.themes.find(theme => theme.id === catalog.system[brightness])?.brightness, brightness, 'System mapping must match brightness');
  }
  for (const theme of catalog.themes) {
    assert(/^[a-z][a-z0-9]*$/.test(theme.id) && !reserved.has(theme.id), `Invalid ID: ${theme.id}`);
    assert(['light', 'dark'].includes(theme.brightness), 'Invalid brightness');
    assert(typeof theme.label === 'string' && theme.label.length > 0, 'Missing label');
    const colors = {...catalog.schemes[theme.brightness], ...theme.colors};
    for (const role of colorRoles) assert(/^#[0-9a-f]{6}$/i.test(colors[role]), `${theme.id}: invalid ${role}`);
    assert(colors.selectionAlpha >= 0 && colors.selectionAlpha <= 1, 'Selection opacity must be 0..1');
    for (const color of theme.backdrop) assert(/^#[0-9a-f]{6}$/i.test(color), `${theme.id}: invalid backdrop`);
    assert(theme.backdrop.length !== 1, 'A gradient needs at least two stops');
    for (const surface of [colors.background, colors.panel, ...theme.backdrop]) {
      for (const role of ['foreground', 'muted']) assert(contrast(colors[role], surface) >= 4.5, `${theme.id}: unreadable ${role}`);
    }
    for (const [foreground, background] of [['primaryForeground', 'primary'], ['destructiveForeground', 'destructive'], ...semanticRoles.filter(role => !role.endsWith('Surface')).map(role => [role, role + 'Surface'])]) {
      assert(contrast(colors[foreground], colors[background]) >= 4.5, `${theme.id}: unreadable ${foreground}`);
    }
  }
  for (const value of Object.values(catalog.interaction)) assert(value >= 0 && value <= 1, 'Interaction opacity must be 0..1');
  return catalog;
}

export function metadata(catalog) {
  return {default: catalog.default, system: catalog.system, themes: Object.fromEntries([
    ...catalog.themes.map(theme => [theme.id, {label: theme.label, brightness: theme.brightness}]),
    [catalog.system.id, {label: catalog.system.label, brightness: 'system'}]
  ])};
}

// The packaged TV shell maps its existing vocabulary to APP semantic roles.
const aliases = {bg: 'background', panel: 'panel', text: 'foreground', muted: 'muted', line: 'border', accent: 'primary', onaccent: 'primaryForeground', soft: 'panel', backdrop: 'backdrop'};

export function compileStyles(catalog, {defaultRoot = false} = {}) {
  const rules = catalog.themes.map(theme => {
    const colors = {...catalog.schemes[theme.brightness], ...theme.colors};
    const variables = colorRoles.map(role => `--opx-theme-${kebab(role)}:${colors[role]};`).join('');
    const backdrop = theme.backdrop.length ? `linear-gradient(135deg,${theme.backdrop.join(',')})` : 'none';
    const selector = (defaultRoot && theme.id === catalog.default ? ':root,' : '') + `html[data-opx-theme="${theme.id}"]`;
    return `${selector}{color-scheme:${theme.brightness};${variables}--opx-theme-backdrop:${backdrop};}`;
  });
  const mapping = Object.entries(aliases).map(([name, role]) => `--${name}:var(--opx-theme-${kebab(role)});`).join('');
  rules.push(`${defaultRoot ? ':root,' : ''}html[data-opx-theme]{${mapping}}`);
  return `/* ${generatedNotice} */\n${rules.join('\n')}\n`;
}

export function compileRuntime(catalog, runtime) {
  return `// ${generatedNotice}\n` + runtime.replace('/* THEME_CATALOG */ null', JSON.stringify(metadata(catalog)));
}

export function compileDart(catalog) {
  const properties = [...colorRoles, 'backdrop', 'selectionAlpha'];
  const themeData = theme => {
    const colors = {...catalog.schemes[theme.brightness], ...theme.colors};
    return `${quote(theme.label)}, Brightness.${theme.brightness},\n    ${colorRoles.map(role => dartColor(colors[role])).join(',\n    ')},\n    ${theme.backdrop.length ? '[' + theme.backdrop.map(dartColor).join(', ') + ']' : 'null'}, ${colors.selectionAlpha}`;
  };
  const defaultTheme = catalog.themes.find(theme => theme.id === catalog.default);
  const declarations = [...catalog.themes.map(theme => `  ${theme.id}(\n    ${themeData(theme)},\n  )`), `  ${catalog.system.id}(\n    ${themeData({...defaultTheme, label: catalog.system.label})},\n  )`];
  return `// ${generatedNotice}
import 'package:flutter/material.dart';

enum AppPalette {
${declarations.join(',\n')};

  const AppPalette(this.label, this.brightness,
    ${properties.map(role => `this.${role}`).join(', ')},
  );
  final String label;
  final Brightness brightness;
  final Color ${colorRoles.join(', ')};
  final List<Color>? backdrop;
  final double selectionAlpha;
  static const defaultPalette = ${catalog.default};
  static const systemLight = ${catalog.system.light};
  static const systemDark = ${catalog.system.dark};
${Object.entries(catalog.interaction).map(([key, value]) => `  static const ${key} = ${value};`).join('\n')}
  bool get isLight => brightness == Brightness.light;
  ThemeMode get mode => this == ${catalog.system.id} ? ThemeMode.system : isLight ? ThemeMode.light : ThemeMode.dark;
  static AppPalette parse(String? id) => values.where((p) => p.name == id).firstOrNull ?? defaultPalette;
  Map<String, Color> get semanticColors => {
${semanticRoles.map(role => `    '${role}': ${role},`).join('\n')}
  };
}
`;
}

export function compileSemanticDart(catalog) {
  return `// ${generatedNotice}
import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AppSemanticColors {
  const AppSemanticColors({${semanticRoles.map(role => `required this.${role}`).join(', ')}});
  final Color ${semanticRoles.join(', ')};
${Object.entries(catalog.player).map(([role, hex]) => `  static const player${role[0].toUpperCase() + role.slice(1)} = ${dartColor(hex)};`).join('\n')}
  static AppSemanticColors of(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final fallback = ShadTheme.of(context).brightness == Brightness.dark ? dark : light;
    return AppSemanticColors(
${semanticRoles.map(role => `      ${role}: colors.custom['${role}'] ?? fallback.${role},`).join('\n')}
    );
  }
${['light', 'dark'].map(brightness => `  static const ${brightness} = AppSemanticColors(\n${semanticRoles.map(role => `    ${role}: ${dartColor(catalog.schemes[brightness][role])},`).join('\n')}\n  );`).join('\n')}
}
`;
}
