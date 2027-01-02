import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:openplayx_playback/playback.dart'
    show PlayerBackend, PlayerEnhancement;
import 'package:package_info_plus/package_info_plus.dart';

import '../../core/capabilities/source_capability.dart';
import '../../data/configuration/source_configuration_service.dart';
import '../../capabilities/space/space_model.dart';
import '../../l10n/app_locale.dart';
import '../player/input/player_keymap.dart';
import '../player/state/player_prefs.dart';
import '../shared/foundations/theme/app_palette.dart';

/// Observes presentation preferences; never owns playback or source lifetimes.
class AppThemeController extends ChangeNotifier {
  AppThemeController({
    this._configuration,
    ThemeMode? initialMode,
    AppPalette? initialPalette,
    String initialLanguage = 'system',
    bool initialDeveloperMode = false,
    bool? initialDeveloperEntryUnlocked,
    Future<String> Function()? appVersion,
  }) : _palette = initialPalette ?? _parse(initialMode?.name),
       _language = initialLanguage,
       _developerMode = initialDeveloperMode,
       _developerEntryUnlocked =
           initialDeveloperEntryUnlocked ?? initialDeveloperMode,
       _appVersion =
           appVersion ??
           (() async => (await PackageInfo.fromPlatform()).version);

  /// Theme of an App without a chosen one, so tests can run in every theme.
  @visibleForTesting
  static AppPalette? debugDefaultPalette;
  static AppPalette _parse(String? id) => id == null || id.isEmpty
      ? debugDefaultPalette ?? AppPalette.parse(id)
      : AppPalette.parse(id);
  SourceConfigurationService? _configuration;
  bool _ownsConfiguration = false;
  AppPalette _palette;
  String _language;
  bool _developerMode;
  bool _developerEntryUnlocked;
  final Future<String> Function() _appVersion;

  /// Taps on the About version number that unlock the developer entry.
  static const developerUnlockTaps = 8;
  bool _followSystemOrientation = true;
  bool get followSystemOrientation => _followSystemOrientation;

  /// Subtitle size factor on this device (screens differ, so not synced).
  double _subtitleScale = 1;
  double get subtitleScale => _subtitleScale;
  PlayerEnhancement _videoEnhancement = PlayerEnhancement.off;
  PlayerEnhancement get videoEnhancement => _videoEnhancement;

  /// What this device keeps up with, see [PlayerBackend.enhancementLimits].
  Map<String, PlayerEnhancement> _enhancementLimits = const {};
  Map<String, PlayerEnhancement> get enhancementLimits => _enhancementLimits;
  bool _videoHighlights = false;
  bool get videoHighlights => _videoHighlights;
  bool _smoothMotion = false;
  bool get smoothMotion => _smoothMotion;

  /// Subtitle shown when nothing is remembered for the media: `system`
  /// (the system languages), `off`, or a language code.
  String _subtitleLanguage = 'system';
  String get subtitleLanguage => _subtitleLanguage;

  /// How the player reacts to input on this device (not synced either).
  PlayerPrefs _playerPrefs = const PlayerPrefs();
  PlayerPrefs get playerPrefs => _playerPrefs;

  /// Keys of the player on this device; its desktop layout uses them.
  PlayerKeymap _playerKeymap = PlayerKeymap.standard;
  PlayerKeymap get playerKeymap => _playerKeymap;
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

  // Appearance, language, subtitle and player preferences belong to this device
  // and are never synced; the Space only decides whose settings partition is read.
  AppPalette _readPalette(String? legacyMode) {
    final local = _configuration?.appearance('themePalette');
    return AppPalette.values.where((p) => p.name == local).firstOrNull ??
        _parse(legacyMode);
  }

  void _sharedChanged() {
    final sync = _sync;
    if (sync == null) return;
    if (_syncOwner != sync.accountId) {
      _syncOwner = sync.accountId;
      final modeName = _configuration?.appearance('themeMode');
      _palette = _readPalette(modeName);
      _language = _configuration?.appearance('language') ?? 'system';
      _readSubtitlePreferences();
      _readPlayerPrefs();
      notifyListeners();
    }
  }

  void _readPlayerPrefs() {
    try {
      _playerPrefs = PlayerPrefs.decode(_configuration?.appearance(_playerKey));
    } catch (_) {
      // Damaged beyond its own format; other preferences still load.
      _playerPrefs = const PlayerPrefs();
    }
    try {
      _playerKeymap = PlayerKeymap.decode(
        _configuration?.appearance(_keymapKey),
      );
    } catch (_) {
      _playerKeymap = PlayerKeymap.standard;
    }
  }

  Map<String, PlayerEnhancement> _readEnhancementLimits() {
    final modes = PlayerEnhancement.values.asNameMap();
    return {
      // `1080p=standard,2160p=off`
      for (final entry in (_configuration?.appearance(_limitsKey) ?? '').split(
        ',',
      ))
        if (entry.split('=') case [final resolution, final mode])
          resolution: ?modes[mode],
    };
  }

  void _readSubtitlePreferences() {
    _videoEnhancement =
        PlayerEnhancement.values.asNameMap()[_configuration?.appearance(
          'videoEnhancement',
        )] ??
        PlayerEnhancement.off;
    _enhancementLimits = _readEnhancementLimits();
    _videoHighlights = _configuration?.appearance('videoHighlights') == 'on';
    _smoothMotion = _configuration?.appearance('smoothMotion') == 'on';
    _subtitleScale =
        double.tryParse(_configuration?.appearance('subtitleScale') ?? '') ?? 1;
    _subtitleLanguage =
        _configuration?.appearance('subtitleLanguage') ?? 'system';
  }

  ThemeMode get mode => _palette.mode;
  AppPalette get palette => _palette;
  String get language => _language;

  /// Shows developer/debug entry points (e.g. the raw metadata page).
  /// Only effective while the developer settings entry is unlocked, so an
  /// upgrade that hides the entry cannot leave debug tools stuck on.
  bool get developerMode => _developerMode && _developerEntryUnlocked;

  /// The developer settings entry is hidden until the About version number is
  /// tapped [developerUnlockTaps] times; it stays for this APP version only.
  bool get developerEntryUnlocked => _developerEntryUnlocked;
  String? get saveError => _saveError;
  Locale? get locale => appLocaleForLanguage(_language);
  Future<void> load() async {
    try {
      if (_configuration == null) {
        _configuration = await SourceConfigurationService.open();
        _ownsConfiguration = true;
      }
      _readPlayerPrefs();
      final value = _configuration!.appearance('themeMode');
      _palette = _readPalette(value);
      _language = _configuration!.appearance('language') ?? 'system';
      _developerMode = _configuration!.appearance('developerMode') == 'true';
      final unlockedFor = _configuration!.appearance('developerEntryVersion');
      if (unlockedFor?.isNotEmpty == true) {
        _developerEntryUnlocked = await _currentVersion() == unlockedFor;
      }
      _followSystemOrientation =
          _configuration!.appearance('followSystemOrientation') != 'false';
      _readSubtitlePreferences();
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
      _saveError = null;
      return true;
    } catch (_) {
      _saveError = 'preferenceSaveFailed';
      notifyListeners();
      return false;
    }
  }

  Future<void> setMode(ThemeMode value) async {
    _palette = AppPalette.parse(value.name);
    notifyListeners();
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
    _language = value;
    notifyListeners();
    if (!await _save('language', value)) return;
    _language = _configuration?.appearance('language') ?? value;
    notifyListeners();
  }

  Future<String?> _currentVersion() async {
    try {
      return await _appVersion();
    } catch (_) {
      return null;
    }
  }

  Future<void> unlockDeveloperEntry() async {
    if (_developerEntryUnlocked) return;
    _developerEntryUnlocked = true;
    notifyListeners();
    final version = await _currentVersion();
    if (version != null) await _save('developerEntryVersion', version);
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

  Future<void> setSubtitleLanguage(String value) async {
    _subtitleLanguage = value;
    notifyListeners();
    await _save('subtitleLanguage', value);
  }

  Future<void> setSubtitleScale(double value) async {
    _subtitleScale = value;
    notifyListeners();
    await _save('subtitleScale', '$value');
  }

  Future<void> setVideoEnhancement(PlayerEnhancement value) async {
    _videoEnhancement = value;
    notifyListeners();
    await _save('videoEnhancement', value.name);
  }

  static const _limitsKey = 'videoEnhancementLimits';

  /// Found out by the player, so no one has to be told.
  Future<void> setEnhancementLimits(
    Map<String, PlayerEnhancement> value,
  ) async {
    _enhancementLimits = value;
    await _save(
      _limitsKey,
      [for (final MapEntry(:key, :value) in value.entries) '$key=${value.name}']
          .join(','),
    );
  }

  Future<void> setVideoHighlights(bool value) async {
    _videoHighlights = value;
    notifyListeners();
    await _save('videoHighlights', value ? 'on' : 'off');
  }

  Future<void> setSmoothMotion(bool value) async {
    _smoothMotion = value;
    notifyListeners();
    await _save('smoothMotion', value ? 'on' : 'off');
  }

  static const _playerKey = 'playerPrefs', _keymapKey = 'playerKeymap';

  /// Of a player window: hands a choice to the main window, which saves it
  /// and tells the other windows. Throws when that is not possible.
  Future<void> Function(PlayerPrefs value)? sharePlayerPrefs;

  /// Applies at once, also where they cannot be saved.
  Future<void> setPlayerPrefs(PlayerPrefs value) async {
    _playerPrefs = value;
    notifyListeners();
    try {
      if (sharePlayerPrefs case final share?) return await share(value);
    } catch (_) {
      // Without the main window the choice is saved here.
    }
    await _save(_playerKey, value.encode());
  }

  static const _layerKey = 'enhancementLayerNotices';
  List<String> _layerNotices = const [];

  /// Whether the viewer was told about the enhancement layer of [video], and
  /// remembers it. Only a digest is kept, of the latest 200 videos.
  Future<bool> enhancementLayerNoticed(ResourceRef video) async {
    final digest = sha256
        .convert(utf8.encode(jsonEncode([video.instanceId, video.id])))
        .toString()
        .substring(0, 16);
    var known = _layerNotices;
    try {
      // Player windows save theirs on their own.
      final saved = _configuration?.appearance(_layerKey) ?? '';
      if (saved.isNotEmpty) known = saved.split(',');
    } catch (_) {
      // Unreadable: what this window knows has to do.
    }
    if (known.contains(digest)) return true;
    _layerNotices = [...known.skip(max(0, known.length - 199)), digest];
    await _save(_layerKey, _layerNotices.join(','));
    return false;
  }

  /// Follows the preferences of the main window without saving them.
  void followPlayerPrefs(String encoded) {
    _playerPrefs = PlayerPrefs.decode(encoded);
    notifyListeners();
  }

  /// Like [setPlayerPrefs].
  Future<void> setPlayerKeymap(PlayerKeymap value) async {
    _playerKeymap = value;
    notifyListeners();
    await _save(_keymapKey, value.encode());
  }

  /// Like [followPlayerPrefs].
  void followPlayerKeymap(String encoded) {
    _playerKeymap = PlayerKeymap.decode(encoded);
    notifyListeners();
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
