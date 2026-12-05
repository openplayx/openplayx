import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_adaptive.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';
import 'package:openplayx/presentation/shared/adaptive/form_page.dart';
import 'package:openplayx/presentation/shared/adaptive/app_page.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../app_test_host.dart';

void main() {
  for (final width in [390.0, 1000.0]) {
    testWidgets(
      'settings menu, confirm, choice and input navigation at $width',
      (tester) async {
        tester.view.physicalSize = Size(width, 1000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        String? selected;
        bool? confirmed;
        late BuildContext page;
        await tester.pumpWidget(
          TestApp(
            home: Scaffold(
              body: Builder(
                builder: (context) {
                  page = context;
                  return SettingsListView(
                    children: [
                      SettingsSection(
                        title: 'Actions',
                        footer: 'Choose carefully',
                        children: [
                          SettingsMenuRow(
                            title: 'Playback',
                            value: 'Current',
                            items: [
                              SettingsMenuItem(
                                'Keep',
                                () => selected = 'keep',
                                selected: true,
                              ),
                              SettingsMenuItem(
                                'Delete',
                                () => selected = 'delete',
                                destructive: true,
                              ),
                            ],
                          ),
                          const SettingsFieldRow(
                            title: 'Name',
                            description: 'Display label',
                            field: TextField(),
                          ),
                          const SettingsRow(
                            title: 'Status',
                            description: 'More detail',
                            icon: Icons.check,
                            control: Text('Ready'),
                            stacked: true,
                            accent: true,
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: () async {
                          confirmed = await showSettingsConfirm(
                            context,
                            title: 'Remove source?',
                            message: 'Media stays on disk',
                            confirmLabel: 'Confirm removal',
                            cancelLabel: 'Keep source',
                            destructive: true,
                          );
                        },
                        child: const Text('Ask'),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Playback'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Delete').last);
        await tester.pumpAndSettle();
        expect(selected, 'delete');
        await tester.tap(find.text('Ask'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Confirm removal'));
        await tester.pumpAndSettle();
        expect(confirmed, isTrue);
        String? choice;
        final picked = Navigator.of(page)
            .push<String>(
              MaterialPageRoute(
                builder: (_) => SettingsChoicePage(
                  title: 'Language',
                  value: 'en',
                  options: const {'en': 'English', 'fr': 'French'},
                  leading: (_) => const Icon(Icons.language),
                ),
              ),
            )
            .then((value) => choice = value);
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('choice-fr')));
        await tester.pumpAndSettle();
        await picked;
        expect(choice, 'fr');
        final input = Navigator.of(page).push<String>(
          MaterialPageRoute(
            builder: (_) => SettingsInputPage(
              title: 'Edit name',
              initial: 'Old',
              saveLabel: 'Save value',
              description: 'Used in lists',
              placeholder: 'Name',
              validate: (value) =>
                  value.trim().isEmpty ? 'Name required' : null,
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(EditableText).last, '');
        await tester.tap(find.text('Save value'));
        await tester.pumpAndSettle();
        expect(find.text('Name required'), findsOneWidget);
        await tester.enterText(find.byType(EditableText).last, 'New name');
        await tester.tap(find.text('Save value'));
        await tester.pumpAndSettle();
        expect(await input, 'New name');
        final settings = pushSettingsPage<void>(
          page,
          title: 'Advanced',
          children: (_) => [const Text('Advanced options')],
          trailing: (context) => [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Done'),
            ),
          ],
        );
        await tester.pumpAndSettle();
        expect(find.text('Advanced options'), findsOneWidget);
        await tester.tap(find.text('Done'));
        await tester.pumpAndSettle();
        await settings;
        expect(tester.takeException(), isNull);
      },
    );
  }
  testWidgets(
    'large text form stacks labels, hides redundant headers and keeps footer actions usable',
    (tester) async {
      await tester.pumpWidget(
        TestApp(
          home: MediaQuery(
            data: const MediaQueryData(
              size: Size(800, 1000),
              textScaler: TextScaler.linear(1.7),
            ),
            child: FormPage(
              title: const Text('Form'),
              pageContext: const PageContextData(pageType: 'test_form'),
              actions: [
                ShadButton(onPressed: () {}, child: const Text('Save form')),
              ],
              children: const [
                SettingsHeaderScope(
                  hidden: true,
                  child: SettingsSection(
                    title: 'Redundant title',
                    children: [
                      SettingsFieldRow(
                        title: 'Server',
                        description: 'Address',
                        field: TextField(),
                      ),
                      SettingsRow(
                        title: 'Value',
                        control: Text('Selected'),
                        icon: Icons.settings,
                        chevron: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Redundant title'), findsNothing);
      expect(find.text('Server'), findsOneWidget);
      expect(find.text('Save form'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
