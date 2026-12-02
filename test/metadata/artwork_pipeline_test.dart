import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/artwork/artwork_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';

import '../data/sources/cloud_sources_test.dart'
    show Client, Request, Response, Headers;

class _Headers extends Headers {
  String mime = 'png';
  @override
  ContentType? get contentType => ContentType('image', mime);
}

class _Response extends Response {
  _Response(List<int> bytes, this.mime, this.size)
    : super(200, bytes, raw: true);
  final String mime;
  final int size;
  @override
  _Headers get headers => _Headers()..mime = mime;
  @override
  int get contentLength => size;
}

class _Request extends Request {
  _Request(super.method, super.uri, super.handler);
  @override
  void abort([Object? exception, StackTrace? stackTrace]) {}
}

class _Client extends Client {
  _Client(super.handler);
  @override
  Future<HttpClientRequest> getUrl(Uri url) => openUrl('GET', url);
  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) async =>
      _Request(method, url, handler);
}

class _SlowSources extends SourceManager {
  final pending = Completer<List<int>>();
  @override
  Future<List<int>> readAttachment(
    ResourceRef ref, {
    int maxBytes = 1024 * 1024,
  }) => pending.future;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final png = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAusB9Wl6zX8AAAAASUVORK5CYII=',
  );
  test('remote artwork checks response type and size before publishing a decoded cache entry', () async {
    final root = Directory.systemTemp.createTempSync('opx_remote_art');
    addTearDown(() => root.deleteSync(recursive: true));
    var mime = 'png', size = png.length;
    List<int> bytes = png;
    final client = _Client((_) => _Response(bytes, mime, size));
    await HttpOverrides.runZoned(() async {
      final service = ArtworkService(SourceManager(), directory: root);
      addTearDown(service.dispose);
      ArtworkDescriptor image(String id) => ArtworkDescriptor(
        id: id,
        type: 'poster',
        remote: Uri.parse('https://image.tmdb.org/t/p/w500/$id.png'),
      );
      final file = await service.load(image('valid'));
      expect(file.readAsBytesSync(), png);
      expect(await service.load(image('valid')), isA<File>());
      mime = 'html';
      await expectLater(
        service.load(image('wrong-mime')),
        throwsA(isA<PluginException>()),
      );
      mime = 'png';
      size = ArtworkService.maxBytes + 1;
      await expectLater(
        service.load(image('too-large')),
        throwsA(isA<PluginException>()),
      );
      size = 0;
      bytes = [];
      await expectLater(
        service.load(image('empty')),
        throwsA(isA<PluginException>()),
      );
      await service.waitForIdle();
      service.dispose();
      await expectLater(
        service.load(image('after-close')),
        throwsA(
          isA<PluginException>().having((e) => e.code, 'code', 'cancelled'),
        ),
      );
    }, createHttpClient: (_) => client);
  });
  test('artwork queue is bounded, visible loads preempt prefetch, and disposal cancels outstanding interests', () async {
    final root = Directory.systemTemp.createTempSync('opx_art_queue');
    addTearDown(() => root.deleteSync(recursive: true));
    final sources = _SlowSources();
    final service = ArtworkService(sources, directory: root);
    ArtworkDescriptor image(int id) => ArtworkDescriptor(
      id: 'queued-$id',
      type: 'poster',
      source: ResourceRef('files', '/$id.png'),
    );
    final results = <Future<Object>>[];
    Future<Object> outcome(Future<File> future) =>
        future.then<Object>((f) => f, onError: (Object e) => e);
    for (var i = 0; i < ArtworkService.maxQueuedLoads + 2; i++) {
      results.add(outcome(service.load(image(i))));
    }
    for (var i = 0; i < 200 && service.loadStats.queued < 64; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    expect(service.loadStats.active, 2);
    expect(service.loadStats.pending, 66);
    final rejected = await outcome(service.load(image(100)));
    expect(rejected, isA<PluginException>());
    final visible = service.acquire(image(101));
    results.add(outcome(visible.file));
    expect(service.loadStats.pending, 66);
    visible.release();
    visible.release();
    service.dispose();
    sources.pending.complete(png);
    final completed = await Future.wait(results);
    expect(completed.every((e) => e is PluginException), isTrue);
    await service.waitForIdle();
    expect(service.loadStats.pending, 0);
  });
}
