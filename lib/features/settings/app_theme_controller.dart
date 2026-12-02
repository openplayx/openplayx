import 'package:flutter/material.dart';

import '../../data/configuration/source_configuration_service.dart';
import '../../capabilities/space/space_model.dart';
import '../../ui/theme/app_palette.dart';

/// Observes presentation preferences; never owns playback or source lifetimes.
class AppThemeController extends ChangeNotifier {
  AppThemeController({
    this._configuration,
    ThemeMode? initialMode,
    AppPalette? initialPalette,
    String initialLanguage = 'system',
    bool initialDeveloperMode = false,
  }) : _palette = initialPalette ?? AppPalette.parse(initialMode?.name),
       _language = initialLanguage,
       _developerMode = initialDeveloperMode;
  SourceConfigurationService? _configuration;
  bool _ownsConfiguration = false;
  AppPalette _palette;
  String _language;
  bool _developerMode;
  bool _followSystemOrientation = true;
  bool get followSystemOrientation => _followSystemOrientation;

  /// Subtitle size factor on this device (screens differ, so not synced).
  double _subtitleScale = 1;
  double get subtitleScale => _subtitleScale;
  String? _saveError;
  SpaceModel? _sync;
  String? _syncOwner;
  void bindSpace(SpaceModel sync) {
    if (identical(_sync, sync)) return;
    _sync?.removeListener(_sharedChanged);
    _sync = sync;
    sync.addListener(_sharedChanged);
    _sharedChanged();
  }

  // Extra palettes are device-local APP preferences. The existing sync API
  // continues to receive only its original system/light/dark themeMode values.
  AppPalette _readPalette(String? legacyMode) {
    final local = _configuration?.appearance('themePalette');
    return AppPalette.values.where((p) => p.name == local).firstOrNull ??
        AppPalette.parse(legacyMode);
  }

  void _sharedChanged() {
    final sync = _sync;
    if (sync == null) return;
    if (_syncOwner != sync.accountId) {
      _syncOwner = sync.accountId;
      final modeName = _configuration?.appearance('themeMode');
      _palette = _readPalette(modeName);
      _language = _configuration?.appearance('language') ?? 'system';
      notifyListeners();
    }
    if (!sync.enabled) return;
    final values = sync.config('appearance')['values'] as Map;
    final palette = _readPalette(values['themeMode'] as String?);
    final language = values['language'] as String? ?? 'system';
    if (palette == _palette && language == _language) return;
    _palette = palette;
    _language = language;
    notifyListeners();
  }

  ThemeMode get mode => _palette.mode;
  AppPalette get palette => _palette;
  String get language => _language;

  /// Shows developer/debug entry points (e.g. the raw metadata page).
  bool get developerMode => _developerMode;
  String? get saveError => _saveError;
  Locale? get locale => switch (_language) {
    'en' => const Locale('en'),
    'zh-Hans' => const Locale.fromSubtags(
      languageCode: 'zh',
      scriptCode: 'Hans',
    ),
    'zh-Hant' => const Locale.fromSubtags(
      languageCode: 'zh',
      scriptCode: 'Hant',
    ),
    _ => null,
  };
  Future<void> load() async {
    try {
      if (_configuration == null) {
        _configuration = await SourceConfigurationService.open();
        _ownsConfiguration = true;
      }
      final value = _configuration!.appearance('themeMode');
      _palette = _readPalette(value);
      _language = _configuration!.appearance('language') ?? 'system';
      _developerMode = _configuration!.appearance('developerMode') == 'true';
      _followSystemOrientation =
          _configuration!.appearance('followSystemOrientation') != 'false';
      _subtitleScale =
          double.tryParse(_configuration!.appearance('subtitleScale') ?? '') ??
          1;
    } catch (_) {
      // An unreadable preference must not prevent application startup.
    }
  }

  Future<bool> _save(String key, String value) async {
    try {
      if (_configuration == null) {
        _configuration = await SourceConfigurationService.open();
        _ownsConfiguration = true;
      }
      _configuration!.saveAppearance(key, value);
      if (_sync?.accountId != null &&
          const ['themeMode', 'language'].contains(key)) {
        await _sync!.patchConfig('appearance', {key: value});
      }
      _saveError = null;
      return true;
    } catch (_) {
      _saveError = 'preferenceSaveFailed';
      notifyListeners();
      return false;
    }
  }

  Future<void> setMode(ThemeMode value) async {
    if (_sync?.enabled != true) {
      _palette = AppPalette.parse(value.name);
      notifyListeners();
    }
    if (!await _save('themeMode', value.name)) return;
    if (_configuration?.appearance('themePalette')?.isNotEmpty == true &&
        !await _save('themePalette', '')) {
      return;
    }
    _palette = _readPalette(_configuration?.appearance('themeMode'));
    notifyListeners();
  }

  Future<void> setPalette(AppPalette value) async {
    final legacyMode = ThemeMode.values
        .where((mode) => mode.name == value.name)
        .firstOrNull;
    if (legacyMode != null) return setMode(legacyMode);
    _palette = value;
    notifyListeners();
    if (!await _save('themePalette', value.name)) return;
    _palette = _readPalette(_configuration?.appearance('themeMode'));
    notifyListeners();
  }

  Future<void> setLanguage(String value) async {
    if (_sync?.enabled != true) {
      _language = value;
      notifyListeners();
    }
    if (!await _save('language', value)) return;
    _language = _configuration?.appearance('language') ?? value;
    notifyListeners();
  }

  Future<void> setDeveloperMode(bool value) async {
    _developerMode = value;
    notifyListeners();
    await _save('developerMode', '$value');
  }

  Future<void> setFollowSystemOrientation(bool value) async {
    _followSystemOrientation = value;
    notifyListeners();
    await _save('followSystemOrientation', '$value');
  }

  Future<void> setSubtitleScale(double value) async {
    _subtitleScale = value;
    notifyListeners();
    await _save('subtitleScale', '$value');
  }

  @override
  void dispose() {
    _sync?.removeListener(_sharedChanged);
    if (_ownsConfiguration) _configuration?.close();
    super.dispose();
  }
}

class AppAppearance extends InheritedNotifier<AppThemeController> {
  const AppAppearance({
    super.key,
    required AppThemeController controller,
    required super.child,
  }) : super(notifier: controller);
  static AppThemeController of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppAppearance>()!.notifier!;
  static AppThemeController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppAppearance>()?.notifier;
}
