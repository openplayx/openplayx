import 'dart:convert';

import 'package:sqlite3/sqlite3.dart';

/// Space scan rules also govern already indexed files. They are a view policy,
/// never evidence that a file disappeared from its server.
class SourceVisibility {
  static String _quote(String value) => "'${value.replaceAll("'", "''")}'";
  static String _path(String value) => value
      .replaceAll('\\', '/')
      .replaceFirst(RegExp(r'^/+'), '')
      .replaceFirst(RegExp(r'/+$'), '');

  static String predicate(Database configuration, String? owner, String alias) {
    if (owner == null) return '1';
    final clauses = <String>[];
    for (final row in configuration.select(
      """SELECT b.id,json_extract(b.data,'\$.root') AS root,c.data
      FROM account_sync b JOIN account_sync c ON c.account=b.account
        AND c.kind='config' AND c.id='source:'||json_extract(b.data,'\$.source_uid')
      WHERE b.account=? AND b.kind='source_binding'""",
      [owner],
    )) {
      final values =
          (jsonDecode(row['data'] as String) as Map)['values'] as Map;
      final root = _path(row['root'] as String? ?? '');
      final item = "rtrim(ltrim(replace($alias.item,char(92),'/'),'/'),'/')";
      String matches(String rule) {
        final path = [root, _path(rule)].where((v) => v.isNotEmpty).join('/');
        if (path.isEmpty) return '1';
        // substr equality treats %, _ and quotes literally, unlike LIKE.
        return '($item=${_quote(path)} OR substr($item,1,length(${_quote('$path/')}))=${_quote('$path/')})';
      }

      final terms = <String>[];
      if (values['scan_enabled'] == false) terms.add('0');
      final roots = (values['scan_roots'] as List? ?? []).cast<String>();
      final excluded = (values['scan_exclusions'] as List? ?? [])
          .cast<String>();
      if (roots.isNotEmpty) terms.add('(${roots.map(matches).join(' OR ')})');
      if (excluded.isNotEmpty) {
        terms.add('NOT (${excluded.map(matches).join(' OR ')})');
      }
      if (terms.isNotEmpty) {
        clauses.add(
          '($alias.source<>${_quote(row['id'] as String)} OR (${terms.join(' AND ')}))',
        );
      }
    }
    return clauses.isEmpty ? '1' : clauses.join(' AND ');
  }
}
