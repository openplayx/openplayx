import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/dlna_source.dart';
import 'package:openplayx/data/sources/source_config.dart';

void main() {
  late HttpServer server;
  late String descriptionXml;
  late String browseXml;
  late int statusCode;

  setUp(() async {
    statusCode = 200;
    descriptionXml = '''
<root xmlns="urn:schemas-upnp-org:device-1-0">
  <device>
    <deviceType>urn:schemas-upnp-org:device:MediaServer:1</deviceType>
    <friendlyName>Test DLNA</friendlyName>
    <serviceList>
      <service>
        <serviceType>urn:schemas-upnp-org:service:ContentDirectory:1</serviceType>
        <controlURL>/ctl/ContentDir</controlURL>
      </service>
    </serviceList>
  </device>
</root>''';
    browseXml = '';
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((req) async {
      await utf8.decoder.bind(req).join();
      req.response.statusCode = statusCode;
      if (req.uri.path == '/desc.xml') {
        req.response.write(descriptionXml);
      } else {
        req.response.write(browseXml);
      }
      await req.response.close();
    });
  });

  tearDown(() async => server.close(force: true));

  SourceConfig config() => SourceConfig(
    id: 'dlna-1',
    name: 'DLNA',
    kind: SourceKind.dlna,
    address: 'http://127.0.0.1:${server.port}/desc.xml',
  );

  test('DlnaPlugin browses containers/items, handles pagination, and resolves streams', () async {
    final plugin = DlnaPlugin(config());
    addTearDown(plugin.dispose);
    expect(plugin.manifest.id, isNotEmpty);

    const didl = '''
<DIDL-Lite xmlns:dc="http://purl.org/dc/elements/1.1/">
  <container id="movies"><dc:title>Movies</dc:title></container>
  <item id="vid1">
    <dc:title>Clip</dc:title>
    <res protocolInfo="http-get:*:image/jpeg:*">http://127.0.0.1:PORT/thumb.jpg</res>
    <res protocolInfo="http-get:*:video/mp4:*">http://127.0.0.1:PORT/clip.mp4</res>
  </item>
  <item id="fallback">
    <dc:title>Fallback</dc:title>
    <res protocolInfo="http-get:*:application/octet-stream:*">http://127.0.0.1:PORT/raw.bin</res>
  </item>
</DIDL-Lite>''';
    final escaped = const HtmlEscape().convert(
      didl.replaceAll('PORT', '${server.port}'),
    );
    browseXml = '''
<s:Envelope xmlns:s="http://schemas.xmlsoap.org/soap/envelope/">
  <s:Body><u:BrowseResponse xmlns:u="urn:schemas-upnp-org:service:ContentDirectory:1">
    <Result>$escaped</Result>
    <NumberReturned>3</NumberReturned>
    <TotalMatches>5</TotalMatches>
  </u:BrowseResponse></s:Body>
</s:Envelope>''';

    final ctx = CallContext.forInstance('dlna-1');
    final page = await plugin.browse(
      const BrowseRequest(offset: 0, limit: 3),
      ctx,
    );
    expect(page.entries, hasLength(3));
    expect(page.entries.first.isFolder, isTrue);
    expect(page.nextOffset, 3);

    // Invalid non-container node throws invalidInput.
    await expectLater(
      plugin.browse(
        BrowseRequest(node: const ResourceRef('dlna-1', 'i:vid1')),
        ctx,
      ),
      throwsA(isA<PluginException>()),
    );

    // Resolve picks the video/mp4 URL over image/jpeg.
    final stream = await plugin.resolve(
      const ResolveRequest(ResourceRef('dlna-1', 'i:vid1')),
      ctx,
    );
    expect(stream.uri.path, '/clip.mp4');

    // Resolve rejects container refs.
    await expectLater(
      plugin.resolve(
        const ResolveRequest(ResourceRef('dlna-1', 'c:movies')),
        ctx,
      ),
      throwsA(isA<PluginException>()),
    );

    // Empty DIDL returns notFound on resolve.
    browseXml = '''
<s:Envelope xmlns:s="http://schemas.xmlsoap.org/soap/envelope/">
  <s:Body><u:BrowseResponse xmlns:u="urn:schemas-upnp-org:service:ContentDirectory:1">
    <Result></Result>
    <NumberReturned>0</NumberReturned>
    <TotalMatches>0</TotalMatches>
  </u:BrowseResponse></s:Body>
</s:Envelope>''';
    await expectLater(
      plugin.resolve(
        const ResolveRequest(ResourceRef('dlna-1', 'i:missing')),
        ctx,
      ),
      throwsA(isA<PluginException>()),
    );
  });

  test('DlnaPlugin rejects foreign control host, missing ContentDirectory, and HTTP errors', () async {
    final ctx = CallContext.forInstance('dlna-1');

    // Foreign host controlURL.
    descriptionXml = '''
<root><device><serviceList><service>
  <serviceType>urn:schemas-upnp-org:service:ContentDirectory:1</serviceType>
  <controlURL>http://evil.example/ctl</controlURL>
</service></serviceList></device></root>''';
    final p1 = DlnaPlugin(config());
    addTearDown(p1.dispose);
    await expectLater(
      p1.browse(const BrowseRequest(), ctx),
      throwsA(isA<PluginException>()),
    );

    // Not a media server (no ContentDirectory).
    descriptionXml = '<root><device><serviceList></serviceList></device></root>';
    final p2 = DlnaPlugin(config());
    addTearDown(p2.dispose);
    await expectLater(
      p2.browse(const BrowseRequest(), ctx),
      throwsA(isA<PluginException>()),
    );

    // HTTP 500 error.
    statusCode = 500;
    final p3 = DlnaPlugin(config());
    addTearDown(p3.dispose);
    await expectLater(
      p3.browse(const BrowseRequest(), ctx),
      throwsA(isA<PluginException>()),
    );
  });
}
