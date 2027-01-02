import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../shared/components/forms/text_context_menu.dart';
import '../../shared/foundations/icons/app_icons.dart';
import 'player_widgets.dart';

/// Lists of at least this many choices can be searched: about what a panel in
/// a small window shows at once.
const searchableFrom = 12;

/// One choice of a [PlayerSearchList], or a caption above some of them.
@immutable
class PlayerListItem {
  const PlayerListItem({
    required this.id,
    required this.label,
    required this.onTap,
    this.detail,
    this.value,
    this.tieBreak,
    this.keywords,
    this.selected = false,
    this.enabled = true,
  }) : isCaption = false;
  const PlayerListItem.caption(this.id, this.label)
    : isCaption = true,
      detail = null,
      value = null,
      tieBreak = null,
      keywords = null,
      selected = false,
      enabled = false,
      onTap = null;

  /// What it stands for, unique in the list and the same while the list
  /// changes; also the key of the row.
  final String id;
  final bool isCaption;
  final String label;
  final String? detail, value;

  /// Shown besides [detail] where another choice looks the same.
  final String? tieBreak;

  /// Found by the search without being shown.
  final String? keywords;
  final bool selected, enabled;
  final VoidCallback? onTap;
}

/// The choices of a player panel. With [search], a long list has a field that
/// filters it and starts with the focus: the arrows mark a match, Enter
/// chooses it. Whatever is marked is known by its id, never by its place.
class PlayerSearchList extends StatefulWidget {
  const PlayerSearchList({
    super.key,
    required this.items,
    required this.rowHeight,
    required this.onClose,
    this.search,
  });
  final List<PlayerListItem> items;
  final double rowHeight;

  /// Text of the field; null where lists cannot be searched.
  final TextEditingController? search;

  /// Escape in an empty field.
  final VoidCallback onClose;

  @override
  State<PlayerSearchList> createState() => _PlayerSearchListState();
}

class _PlayerSearchListState extends State<PlayerSearchList> {
  final _focus = FocusNode(debugLabel: 'player-list-search');
  final _scroll = ScrollController();
  final _keys = <String, GlobalKey>{};

  /// Stays for as long as the list is open, also if it becomes short.
  bool _searchable = false;

  /// The search without text that an input method has not decided yet.
  String _query = '';

  /// Picked by the arrows or as the first match; null follows the current
  /// choice.
  String? _marked;

  /// The choices shown now that can be chosen.
  var _choices = const <PlayerListItem>[];

  @override
  void initState() {
    super.initState();
    widget.search?.addListener(_textChanged);
    _focus.addListener(_rebuild);
    _checkLength();
  }

  @override
  void didUpdateWidget(PlayerSearchList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.search != oldWidget.search) {
      oldWidget.search?.removeListener(_textChanged);
      widget.search?.addListener(_textChanged);
    }
    _checkLength();
  }

  @override
  void dispose() {
    widget.search?.removeListener(_textChanged);
    _focus.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _rebuild() => setState(() {});

  void _checkLength() {
    if (_searchable ||
        widget.search == null ||
        widget.items.where((item) => !item.isCaption).length < searchableFrom) {
      return;
    }
    _searchable = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _reveal(center: true);
      // A row that already has the focus keeps it.
      final focused = FocusManager.instance.primaryFocus;
      if (focused == null || _focus.ancestors.contains(focused)) {
        _focus.requestFocus();
      }
    });
  }

  bool get _composing {
    final range = widget.search!.value.composing;
    return range.isValid && !range.isCollapsed;
  }

  void _textChanged() {
    if (_composing) return;
    final query = widget.search!.text.trim();
    if (query == _query) return;
    setState(() {
      _query = query;
      _marked = null;
    });
    _revealLater();
  }

  static bool _matches(String text, List<String> words) {
    final all = text.toLowerCase();
    return words.every(all.contains);
  }

  /// [PlayerListItem.detail] of every choice, longer where it would look like
  /// another one.
  Map<String, String?> _details() {
    (String, String?, String?) look(PlayerListItem item) =>
        (item.label, item.detail, item.value);
    final counts = <Object, int>{}, seen = <Object, int>{};
    final choices = widget.items.where((item) => !item.isCaption);
    for (final item in choices) {
      counts.update(look(item), (n) => n + 1, ifAbsent: () => 1);
    }
    return {
      for (final item in choices)
        item.id: counts[look(item)] == 1
            ? item.detail
            : [
                ?item.detail,
                ?item.tieBreak,
                '#${seen.update(look(item), (n) => n + 1, ifAbsent: () => 1)}',
              ].join(' · '),
    };
  }

  PlayerListItem? get _mark =>
      _choices.where((item) => item.id == _marked).firstOrNull ??
      (_query.isEmpty
          ? _choices.where((item) => item.selected).firstOrNull
          : null) ??
      _choices.firstOrNull;

  void _move(int by) {
    final mark = _mark;
    if (mark == null) return;
    final index = _choices.indexOf(mark) + by;
    if (index < 0 || index >= _choices.length) return;
    setState(() => _marked = _choices[index].id);
    _revealLater();
  }

  void _revealLater() =>
      WidgetsBinding.instance.addPostFrameCallback((_) => _reveal());

  /// Scrolls only the rows, not the panel around them.
  void _reveal({bool center = false}) {
    if (!mounted || !_scroll.hasClients) return;
    final row = _keys[_mark?.id]?.currentContext?.findRenderObject();
    if (row == null) return;
    final position = _scroll.position;
    if (center) {
      position.ensureVisible(row, alignment: .5);
      return;
    }
    for (final edge in const [
      ScrollPositionAlignmentPolicy.keepVisibleAtStart,
      ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
    ]) {
      position.ensureVisible(row, alignmentPolicy: edge);
    }
  }

  KeyEventResult _handleKey(FocusNode _, KeyEvent event) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    final act = switch (event.logicalKey) {
      LogicalKeyboardKey.arrowDown => () => _move(1),
      LogicalKeyboardKey.arrowUp => () => _move(-1),
      LogicalKeyboardKey.enter ||
      LogicalKeyboardKey.numpadEnter => () => _mark?.onTap?.call(),
      LogicalKeyboardKey.escape =>
        widget.search!.text.isEmpty ? widget.onClose : widget.search!.clear,
      _ => null,
    };
    if (act == null) return KeyEventResult.ignored;
    // They belong to the input method, which only gets what nobody took.
    if (_composing) return KeyEventResult.skipRemainingHandlers;
    final arrow =
        event.logicalKey == LogicalKeyboardKey.arrowDown ||
        event.logicalKey == LogicalKeyboardKey.arrowUp;
    if (arrow || event is! KeyRepeatEvent) act();
    return KeyEventResult.handled;
  }

  Widget _row(PlayerListItem item, String? detail) => PlayerMenuRow(
    key: ValueKey(item.id),
    label: item.label,
    subtitle: detail,
    value: item.value,
    height: widget.rowHeight,
    selected: item.selected,
    enabled: item.enabled,
    onTap: item.onTap,
  );

  Widget _caption(PlayerListItem item) =>
      PlayerSectionLabel(item.label, key: ValueKey(item.id));

  @override
  Widget build(BuildContext context) {
    if (!_searchable) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final item in widget.items)
            item.isCaption ? _caption(item) : _row(item, item.detail),
        ],
      );
    }
    final l = AppLocalizations.of(context);
    final details = _details();
    final words = _query.toLowerCase().split(RegExp(r'\s+'));
    final shown = <PlayerListItem>[];
    PlayerListItem? caption;
    for (final item in widget.items) {
      if (item.isCaption) {
        caption = item;
      } else if (_matches(
        [item.label, ?details[item.id], ?item.value, ?item.keywords].join('\n'),
        words,
      )) {
        if (caption != null) shown.add(caption);
        caption = null;
        shown.add(item);
      }
    }
    _choices = [
      for (final item in shown)
        if (item.enabled && item.onTap != null) item,
    ];
    final mark = _mark;
    // The list may change before Enter: what is marked stays what it is.
    if (_query.isNotEmpty) _marked = mark?.id;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 4, 4, 6),
          child: Focus(
            canRequestFocus: false,
            skipTraversal: true,
            onKeyEvent: _handleKey,
            child: ShadInput(
              contextMenuBuilder: buildTextContextMenu,
              key: const Key('player-list-search'),
              controller: widget.search,
              focusNode: _focus,
              autocorrect: false,
              enableSuggestions: false,
              leading: const Icon(AppIcons.search, size: 16),
              placeholder: Text(l.plListSearch),
              // Input methods report being done; the field keeps the focus.
              onEditingComplete: () {},
              // The player takes the focus of a press itself.
              onPressedOutside: (_) {},
            ),
          ),
        ),
        ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: (MediaQuery.sizeOf(context).height * .45).clamp(
              120,
              480,
            ),
          ),
          child: SingleChildScrollView(
            key: const Key('player-list-rows'),
            controller: _scroll,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (shown.isEmpty)
                  Semantics(
                    liveRegion: true,
                    child: PlayerMenuRow(
                      key: const Key('player-list-no-match'),
                      label: l.plListNoMatch,
                      enabled: false,
                    ),
                  ),
                for (final item in shown)
                  if (item.isCaption)
                    _caption(item)
                  else
                    DecoratedBox(
                      key: _keys.putIfAbsent(item.id, GlobalKey.new),
                      position: DecorationPosition.foreground,
                      decoration: BoxDecoration(
                        border: _focus.hasFocus && identical(item, mark)
                            ? PlayerStyle.focusBorder
                            : null,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: _row(item, details[item.id]),
                    ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
