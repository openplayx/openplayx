import 'package:flutter/material.dart';

import '../../data/configuration/source_configuration_service.dart';
import '../../data/sync/sync_service.dart';

/// Observes presentation preferences; never owns playback or source lifetimes.
class AppThemeController extends ChangeNotifier {
  AppThemeController({
    this._configuration,
    ThemeMode initialMode = ThemeMode.system,
    String initialLanguage = 'system',
    bool initialDeveloperMode = false,
  }) : _mode = initialMode,
       _language = initialLanguage,
       _developerMode = initialDeveloperMode;
  SourceConfigurationService? _configuration;
  bool _ownsConfiguration = false;
  ThemeMode _mode;
  String _language;
  bool _developerMode;
  bool _followSystemOrientation = true;
  bool get followSystemOrientation => _followSystemOrientation;
  String? _saveError;
  AccountSyncService? _sync;
  String? _syncOwner;
  void bindSync(AccountSyncService sync) {
    if (identical(_sync, sync)) return;
    _sync?.removeListener(_sharedChanged);
    _sync = sync;
    sync.addListener(_sharedChanged);
    _sharedChanged();
  }

  void _sharedChanged() {
    final sync = _sync;
    if (sync == null) return;
    if (_syncOwner != sync.accountId) {
      _syncOwner = sync.accountId;
      final modeName = _configuration?.appearance('themeMode');
      _mode =
          ThemeMode.values.where((m) => m.name == modeName).firstOrNull ??
          ThemeMode.system;
      _language = _configuration?.appearance('language') ?? 'system';
      notifyListeners();
    }
    if (!sync.enabled) return;
    final values = sync.config('appearance')['values'] as Map;
    final mode =
        ThemeMode.values
            .where((m) => m.name == values['themeMode'])
            .firstOrNull ??
        ThemeMode.system;
    final language = values['language'] as String? ?? 'system';
    if (mode == _mode && language == _language) return;
    _mode = mode;
    _language = language;
    notifyListeners();
  }

  ThemeMode get mode => _mode;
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
      _mode =
          ThemeMode.values.where((m) => m.name == value).firstOrNull ??
          ThemeMode.system;
      _language = _configuration!.appearance('language') ?? 'system';
      _developerMode = _configuration!.appearance('developerMode') == 'true';
      _followSystemOrientation =
          _configuration!.appearance('followSystemOrientation') != 'false';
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
      if (_sync?.enabled == true &&
          const ['themeMode', 'language'].contains(key)) {
        await _sync!.patchConfig('appearance', {key: value});
      }
      _configuration!.saveAppearance(key, value);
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
      _mode = value;
      notifyListeners();
    }
    if (!await _save('themeMode', value.name)) return;
    final applied = _configuration?.appearance('themeMode');
    _mode =
        ThemeMode.values.where((m) => m.name == applied).firstOrNull ?? value;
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
