import 'package:flutter/material.dart';

/// A text above the controls that tells the viewer about the video, with what
/// can be done about it. It never takes the focus by itself.
class PlayerNotice extends StatelessWidget {
  const PlayerNotice({
    super.key,
    required this.television,
    required this.text,
    this.actions = const [],
  });

  final bool television;
  final String text;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(
      maxWidth: (MediaQuery.sizeOf(context).width - 48).clamp(
        0,
        television ? 560 : 400,
      ),
    ),
    child: Material(
      color: Colors.black87,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              liveRegion: true,
              child: Text(
                text,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: television ? 20 : 14,
                  height: 1.4,
                ),
              ),
            ),
            if (actions.isNotEmpty) ...[
              if (television) const SizedBox(height: 12),
              Wrap(spacing: 8, children: actions),
            ],
          ],
        ),
      ),
    ),
  );
}
