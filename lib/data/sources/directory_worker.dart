import 'dart:async';
import 'dart:isolate';

import '../../core/capabilities/source_capability.dart';
import 'source_config.dart';
import 'file_sources.dart';

/// Keeps complete directory snapshots and protocol parsing outside the UI heap.
/// Only a requested page crosses back; the worker owns its SMB socket.
class DirectoryWorker {
  DirectoryWorker(this.config, this.password);
  final SourceConfig config;
  final String password;
  Future<SendPort>? _starting;
  bool _closed = false;
  Future<SendPort> _start() async {
    final ready = ReceivePort();
    await Isolate.spawn(_serve, [ready.sendPort, config, password]);
    try {
      return await ready.first as SendPort;
    } finally {
      ready.close();
    }
  }

  Future<BrowseResult> browse(BrowseRequest request) async {
    if (_closed) throw StateError('Directory worker closed');
    final port = await (_starting ??= _start());
    if (_closed) throw StateError('Directory worker closed');
    final reply = ReceivePort();
    try {
      port.send([reply.sendPort, request]);
      final result = await reply.first.timeout(const Duration(minutes: 2));
      if (result is BrowseResult) return result;
      if (result is PluginException) throw result;
      throw StateError('$result');
    } finally {
      reply.close();
    }
  }

  Future<void> close() async {
    _closed = true;
    if (_starting != null) (await _starting!).send(null);
  }

  static Future<void> _serve(List<Object> args) async {
    final config = args[1] as SourceConfig;
    final SourceCapability source = config.kind == SourceKind.local
        ? LocalFolderPlugin(config)
        : SmbPlugin(config, args[2] as String);
    final port = ReceivePort();
    (args[0] as SendPort).send(port.sendPort);
    try {
      await for (final dynamic message in port) {
        if (message == null) break;
        final reply = message[0] as SendPort;
        try {
          reply.send(
            await source.browse(
              message[1] as BrowseRequest,
              CallContext.forInstance(config.id),
            ),
          );
        } on PluginException catch (e) {
          reply.send(e);
        } catch (e) {
          reply.send('$e');
        }
      }
    } finally {
      port.close();
      await (source as Plugin).dispose();
    }
  }
}
