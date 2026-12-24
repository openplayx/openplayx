part of 'player_page.dart';

/// Titles and the menu of a disc. While a menu is on screen, the picture, the
/// arrow keys and OK belong to it.
extension _PlayerDisc on PlayerPageState {
  DiscController get _disc => _player.disc;

  bool get _discMenuUsable =>
      _disc.menuActive &&
      _enabled &&
      !_locked &&
      _panel == PlayerPanel.none &&
      _precise == null;

  /// Whether a click on the picture goes to the menu of the disc.
  bool get _discPointer => _discMenuUsable && _disc.supportsPointer;

  /// Whether the buttons in the middle, the title and the timeline would lie
  /// on the buttons of the menu. A menu has no use for them.
  bool get _discNeedsPicture => _disc.menuActive && _disc.supportsPointer;

  /// The bars lie on the picture and would take the clicks meant for the
  /// buttons of the menu below them: what misses their own buttons goes on.
  Widget _discBehind(Widget bar) => GestureDetector(
    behavior: _discPointer
        ? HitTestBehavior.opaque
        : HitTestBehavior.deferToChild,
    excludeFromSemantics: true,
    onTapUp: _discPointer
        ? (details) => _discTap(details.globalPosition)
        : null,
    child: bar,
  );

  String _discTitleName(PlayerDiscTitle title) => title.isMenu
      ? l.plDiscMenu
      : title.name ?? l.plDiscTitleNumber(_disc.numberOf(title));

  String? get _currentDiscTitle => switch (_disc.titles
      .where((title) => title.id == _disc.current)
      .firstOrNull) {
    final title? => _discTitleName(title),
    null => null,
  };

  void _openDiscTitle(PlayerDiscTitle title) {
    if (!_enabled) return;
    _cancelSeek();
    _flash(
      title.isMenu ? AppIcons.disc : AppIcons.playlist,
      _discTitleName(title),
    );
    unawaited(_disc.select(title));
  }

  /// [global] in 0..1 of the picture; null outside it. The box follows the
  /// zoom, the rotation and the fit of the picture.
  Offset? _discPosition(Offset global) {
    final box = _pictureKey.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.hasSize || box.size.isEmpty) return null;
    final local = box.globalToLocal(global);
    final position = Offset(
      local.dx / box.size.width,
      local.dy / box.size.height,
    );
    return position.dx < 0 ||
            position.dy < 0 ||
            position.dx > 1 ||
            position.dy > 1
        ? null
        : position;
  }

  void _discHover(Offset global) {
    if (!_discPointer) return;
    final position = _discPosition(global);
    if (position != null) _disc.point(position);
  }

  void _discTap(Offset global) {
    final position = _discPosition(global);
    if (position == null) {
      return _mobileDisplay ? _onSingleTap() : _pictureClicked();
    }
    unawaited(_disc.click(position));
    // Touch screens have no other way to the controls: they come when the
    // tap led nowhere.
    if (!_mobileDisplay) return;
    if (_controlsVisible) return _toggleControls();
    final title = _disc.current, media = _player.mediaEpoch;
    unawaited(
      Future<void>.delayed(const Duration(milliseconds: 1200), () {
        if (mounted &&
            media == _player.mediaEpoch &&
            title == _disc.current &&
            _discMenuUsable) {
          _showControls();
        }
      }),
    );
  }

  static final _discKeys = {
    LogicalKeyboardKey.arrowUp: PlayerDiscAction.up,
    LogicalKeyboardKey.arrowDown: PlayerDiscAction.down,
    LogicalKeyboardKey.arrowLeft: PlayerDiscAction.left,
    LogicalKeyboardKey.arrowRight: PlayerDiscAction.right,
    LogicalKeyboardKey.enter: PlayerDiscAction.select,
    LogicalKeyboardKey.numpadEnter: PlayerDiscAction.select,
    LogicalKeyboardKey.select: PlayerDiscAction.select,
    LogicalKeyboardKey.gameButtonA: PlayerDiscAction.select,
  };

  /// Whether the menu of the disc took the key.
  bool _handleDiscKey(KeyEvent event) {
    final action = _discKeys[event.logicalKey];
    final keyboard = HardwareKeyboard.instance;
    if (action == null ||
        !_discMenuUsable ||
        !_playerFocus.hasPrimaryFocus ||
        keyboard.isShiftPressed ||
        keyboard.isAltPressed ||
        keyboard.isControlPressed ||
        keyboard.isMetaPressed) {
      return false;
    }
    if (event is KeyDownEvent ||
        event is KeyRepeatEvent && action != PlayerDiscAction.select) {
      unawaited(_disc.send(action));
    }
    return true;
  }

  Widget _titlesContent() => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (!_television) PlayerSectionLabel(l.plDiscTitles),
      _choiceList([
        for (final title in [?_disc.menu, ..._disc.films])
          PlayerListItem(
            id: 'title-${title.id}',
            label: _discTitleName(title),
            value: title.duration > Duration.zero
                ? formatClock(title.duration, title.duration)
                : null,
            selected: title.id == _disc.current,
            enabled: _enabled,
            onTap: () {
              _closePanel();
              _openDiscTitle(title);
            },
          ),
      ]),
    ],
  );

  String get _deinterlaceValue => switch (_disc.deinterlace) {
    PlayerDeinterlace.auto => l.plDeinterlaceAuto,
    PlayerDeinterlace.on => l.plInvertColorsOn,
    PlayerDeinterlace.off => l.plInvertColorsOff,
  };

  Widget _deinterlaceRow() => PlayerMenuRow(
    key: const Key('playback-menu-deinterlace'),
    icon: AppIcons.deinterlace,
    label: l.plDeinterlace,
    value: _deinterlaceValue,
    height: 44,
    enabled: _enabled,
    onTap: () => unawaited(
      _disc.setDeinterlace(
        PlayerDeinterlace.values[(_disc.deinterlace.index + 1) %
            PlayerDeinterlace.values.length],
      ),
    ),
  );
}
