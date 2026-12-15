import 'package:flutter/material.dart';

import '../../capabilities/space/space_model.dart';
import '../../l10n/l10n.dart';

Future<({String id, String? name})?> showWatchGroupDialog(
  BuildContext context, {
  required SpaceModel space,
  required String deviceName,
  required String title,
  required String confirmLabel,
  String? details,
  String? initialGroup,
  VoidCallback? onReject,
}) async {
  final owner = space.accountId;
  await space.loadWatchGroups();
  if (!context.mounted || owner != space.accountId) return null;
  return showDialog<({String id, String? name})>(
    context: context,
    builder: (_) => _WatchGroupDialog(
      groups: space.watchGroups,
      deviceName: deviceName,
      title: title,
      confirmLabel: confirmLabel,
      details: details,
      initialGroup: initialGroup,
      onReject: onReject,
    ),
  );
}

class _WatchGroupDialog extends StatefulWidget {
  const _WatchGroupDialog({
    required this.groups,
    required this.deviceName,
    required this.title,
    required this.confirmLabel,
    this.details,
    this.initialGroup,
    this.onReject,
  });
  final List<Map<String, dynamic>> groups;
  final String deviceName, title, confirmLabel;
  final String? details, initialGroup;
  final VoidCallback? onReject;
  @override
  State<_WatchGroupDialog> createState() => _WatchGroupDialogState();
}

class _WatchGroupDialogState extends State<_WatchGroupDialog> {
  late final _name = TextEditingController(text: widget.deviceName);
  late String _group = widget.initialGroup ?? 'new';
  final _newId = SpaceModel.newWatchGroupId();
  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.details != null) ...[
                Text(widget.details!),
                const SizedBox(height: 16),
              ],
              Text(l.syncWatchGroupHint),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                key: const ValueKey('watch-group-select'),
                initialValue: _group,
                isExpanded: true,
                decoration: InputDecoration(labelText: l.syncWatchGroup),
                items: [
                  DropdownMenuItem(
                    value: 'new',
                    child: Text(l.syncWatchGroupIndependent),
                  ),
                  const DropdownMenuItem(
                    value: 'default',
                    child: _DefaultGroupLabel(),
                  ),
                  for (final group in widget.groups)
                    if (group['watch_group_id'] != 'default')
                      DropdownMenuItem(
                        value: group['watch_group_id'] as String,
                        child: Text(
                          group['name'] as String,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => _group = v);
                },
              ),
              if (_group == 'new')
                TextField(
                  key: const ValueKey('watch-group-name'),
                  controller: _name,
                  maxLength: 100,
                  decoration: InputDecoration(labelText: l.syncWatchGroupName),
                  onChanged: (_) => setState(() {}),
                ),
              if (widget.initialGroup != null) ...[
                const SizedBox(height: 12),
                Text(l.syncWatchGroupChangeHint),
              ],
            ],
          ),
        ),
      ),
      actions: [
        if (widget.onReject case final reject?)
          TextButton(
            key: const ValueKey('watch-group-reject'),
            onPressed: () {
              reject();
              Navigator.pop(context);
            },
            child: Text(l.syncSpaceReject),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel),
        ),
        FilledButton(
          key: const ValueKey('watch-group-confirm'),
          onPressed: _group == 'new' && _name.text.trim().isEmpty
              ? null
              : () => Navigator.pop(context, (
                  id: _group == 'new' ? _newId : _group,
                  name: _group == 'new' ? _name.text.trim() : null,
                )),
          child: Text(widget.confirmLabel),
        ),
      ],
    );
  }
}

class _DefaultGroupLabel extends StatelessWidget {
  const _DefaultGroupLabel();
  @override
  Widget build(BuildContext context) =>
      Text(AppLocalizations.of(context).syncWatchGroupDefault);
}
