import 'package:flutter/material.dart';

import '../../../shared/adaptations/tv/tv_action.dart';

/// Remote presentation of a shared player command. Selection, capability
/// checks and command execution remain in the common panel.
class TvPlayerMenuRow extends StatelessWidget {
  const TvPlayerMenuRow({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.value,
    this.subtitle,
    this.selected = false,
    this.chevron = false,
    this.enabled = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final String? value, subtitle;
  final bool selected, chevron, enabled;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: TvAction(
      label: label,
      selected: selected,
      // Read-only information must also be focusable so the remote can scroll
      // it into view; unavailable commands remain outside traversal.
      onPressed: enabled ? (onPressed ?? () {}) : null,
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 26),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 20)),
                if (subtitle != null)
                  Text(subtitle!, style: const TextStyle(fontSize: 16)),
                if (value != null)
                  // The row's own color, dimmed: the focused row is light with
                  // dark text, where a fixed light gray cannot be read.
                  Builder(
                    builder: (context) => Text(
                      value!,
                      style: TextStyle(
                        fontSize: 17,
                        color: DefaultTextStyle.of(
                          context,
                        ).style.color?.withValues(alpha: .7),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (selected) const Icon(Icons.check),
          if (chevron) const Icon(Icons.chevron_right),
        ],
      ),
    ),
  );
}

class TvPlayerChoiceWrap<T> extends StatelessWidget {
  const TvPlayerChoiceWrap({
    super.key,
    required this.options,
    required this.selected,
    required this.label,
    required this.onSelected,
  });

  final List<T> options;
  final T selected;
  final String Function(T) label;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 10,
    runSpacing: 10,
    children: [
      for (final option in options)
        TvAction(
          selected: option == selected,
          onPressed: () => onSelected(option),
          child: Text(label(option), style: const TextStyle(fontSize: 20)),
        ),
    ],
  );
}
