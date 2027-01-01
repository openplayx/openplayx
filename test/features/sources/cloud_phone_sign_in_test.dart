import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/core/app_platform.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/cloud_file_source.dart';
import 'package:openplayx/data/sources/cloud_oauth.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/l10n/l10n.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';
import 'package:openplayx/presentation/sources/add_video_page.dart';
import 'package:openplayx/presentation/sources/source_instance_form.dart';

import '../../app_test_host.dart';
import '../../support/fake_sign_in_api.dart';
import 'source_flow_test.dart' show MemorySources;

class _Library implements LibraryService {
  _Library(this.space);
  @override
  final SpaceModel space;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Drive implements CloudFileSource {
  @override
  Future<String?> get accountId async => 'account';
  @override
  Future<String?> get accountName async => 'lin@example.com';
  @override
  Future<CloudFile> root() async =>
      const CloudFile('root', 'My Drive', folder: true);
  @override
  Future<BrowseResult> browse(
    BrowseRequest request,
    CallContext context,
  ) async => const BrowseResult([]);
  @override
  Future<void> dispose() async {}
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  tearDown(() => AppPlatform.debugOperatingSystem = null);

  Finder key(String value) => find.byKey(ValueKey(value));

  Future<void> settle(WidgetTester tester, [int seconds = 0]) async {
    for (var i = 0; i < 10 + seconds * 2; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 5)),
      );
      await tester.pump(
        seconds == 0
            ? const Duration(milliseconds: 20)
            : const Duration(milliseconds: 500),
      );
    }
  }

  bool focused(Finder row) {
    final context = FocusManager.instance.primaryFocus?.context;
    return context != null &&
        find
            .descendant(
              of: row,
              matching: find.byElementPredicate((e) => e == context),
            )
            .evaluate()
            .isNotEmpty;
  }

  void television(WidgetTester tester, [String system = 'tizen']) {
    AppPlatform.debugOperatingSystem = system;
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  CloudTokens? given;
  Future<void> openForm(
    WidgetTester tester,
    SpaceModel space, {
    SourceKind kind = SourceKind.googledrive,
  }) async {
    given = null;
    final sources = MemorySources();
    addTearDown(sources.dispose);
    await tester.pumpWidget(
      AppExperience(
        television: true,
        child: TestApp(
          home: SourceInstanceForm(
            manager: sources,
            initialKind: kind,
            providerSelected: true,
            space: space,
            cloudProviderFactory: (config, session, {required ownsSession}) {
              given = session.tokens;
              return _Drive();
            },
          ),
        ),
      ),
    );
    await settle(tester);
  }

  for (final system in ['tizen', 'webos', 'vega', 'tvos', 'android']) {
    testWidgets('a $system TV offers the drives a phone can sign in to', (
      tester,
    ) async {
      television(tester, system);
      final api = FakeSignInApi();
      Future<void> open() async {
        final sources = MemorySources();
        addTearDown(sources.dispose);
        await tester.pumpWidget(
          AppExperience(
            television: true,
            child: TestApp(
              home: AddVideoPage(
                key: UniqueKey(),
                sources: sources,
                library: _Library(api.device()),
              ),
            ),
          ),
        );
        await settle(tester);
      }

      SettingsRow row(SourceKind kind) => tester.widget(
        find.byKey(ValueKey('add-video-${kind.name}'), skipOffstage: false),
      );

      api.supported = false;
      await open();
      for (final kind in [SourceKind.googledrive, SourceKind.dropbox]) {
        expect(row(kind).description, isNot(appStrings.cloudPhoneSignInHint));
        expect(row(kind).onTap != null, CloudOAuth.available(kind));
      }

      api.supported = true;
      await open();
      for (final kind in [SourceKind.googledrive, SourceKind.dropbox]) {
        expect(row(kind).description, appStrings.cloudPhoneSignInHint);
        expect(row(kind).onTap, isNotNull);
      }
      expect(
        row(SourceKind.onedrive).description,
        isNot(appStrings.cloudPhoneSignInHint),
      );
    });
  }

  testWidgets('the TV shows a code, follows the phone and signs in', (
    tester,
  ) async {
    television(tester);
    final api = FakeSignInApi();
    final phone = api.device().cloudSignIn;
    await openForm(tester, api.device());
    expect(
      tester.widget<SettingsRow>(key('cloud-auth-action')).title,
      appStrings.cloudPhoneSignIn,
    );
    await tester.tap(key('cloud-auth-action'));
    await settle(tester);
    expect(key('cloud-handoff-qr'), findsOneWidget);
    expect(find.text('K7M4Q 2XR9T'), findsOneWidget);
    expect(find.text(appStrings.cloudPhoneBadgeScan), findsOneWidget);
    expect(find.text(appStrings.cloudPhoneExpiresIn('10:00')), findsOneWidget);
    expect(focused(key('cloud-handoff-cancel-waiting')), isTrue);
    expect(tester.takeException(), isNull);

    AppPlatform.debugOperatingSystem = 'ios';
    final offer = (await tester.runAsync(() => phone.lookup('K7M4Q2XR9T')))!;
    AppPlatform.debugOperatingSystem = 'tizen';
    await settle(tester, 4);
    expect(find.text(appStrings.cloudPhoneBadgeSignIn), findsOneWidget);
    expect(
      find.text(appStrings.syncSpaceSafetyCode(offer.safetyCode)),
      findsOneWidget,
    );
    expect(focused(key('cloud-handoff-cancel-scanned')), isTrue);

    final tokens = CloudTokens('a', 'r', DateTime.utc(2030));
    await tester.runAsync(() => phone.deliver(offer, tokens));
    await settle(tester, 4);
    expect(given?.refreshToken, 'r');
    expect(api.status, 'received');
    expect(find.text(appStrings.cloudAuthStatusAuthorized), findsOneWidget);
    expect(key('cloud-handoff-qr'), findsNothing);
  });

  testWidgets('a rejected or expired code can be replaced', (tester) async {
    television(tester);
    final api = FakeSignInApi();
    await openForm(tester, api.device(), kind: SourceKind.dropbox);
    await tester.tap(key('cloud-auth-action'));
    await settle(tester);
    for (final (status, title, step) in [
      ('rejected', appStrings.cloudPhoneRejected, 'rejected'),
      ('expired', appStrings.cloudPhoneExpired, 'expired'),
    ]) {
      api.status = status;
      await settle(tester, 4);
      expect(find.text(title), findsOneWidget);
      expect(focused(key('cloud-handoff-action-$step')), isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await settle(tester);
      expect(key('cloud-handoff-qr'), findsOneWidget);
    }
    expect(api.starts, 3);

    await tester.tap(key('cloud-handoff-cancel-waiting'));
    await settle(tester);
    expect(key('cloud-auth-action'), findsOneWidget);
    expect(api.status, 'cancelled');
  });

  testWidgets('leaving the page takes the code back', (tester) async {
    television(tester);
    final api = FakeSignInApi();
    await openForm(tester, api.device());
    await tester.tap(key('cloud-auth-action'));
    await settle(tester);
    await tester.pumpWidget(const SizedBox());
    await settle(tester);
    expect(api.status, 'cancelled');
  });

  testWidgets('offline says so and retries', (tester) async {
    television(tester);
    final api = FakeSignInApi();
    await openForm(tester, api.device());
    api.offline = true;
    await tester.tap(key('cloud-auth-action'));
    await settle(tester);
    expect(find.text(appStrings.cloudPhoneFailed), findsOneWidget);
    api.offline = false;
    await tester.tap(key('cloud-handoff-action-failed'));
    await settle(tester);
    expect(key('cloud-handoff-qr'), findsOneWidget);
  });

  testWidgets('a TV without a Space is sent to join one first', (tester) async {
    television(tester);
    final api = FakeSignInApi();
    await openForm(tester, api.device(joined: false));
    await tester.tap(key('cloud-auth-action'));
    await settle(tester);
    expect(find.text(appStrings.cloudPhoneSpaceTitle), findsOneWidget);
    expect(find.text(appStrings.cloudPhoneSpaceFooter), findsOneWidget);
    expect(focused(key('cloud-handoff-action-needsSpace')), isTrue);
    expect(api.starts, 0);
  });
}
