import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project_app/app.dart';
import 'package:project_app/theme/app_theme.dart';
import 'package:project_app/widgets/widgets.dart';

/// Each tab with text that only its screen shows.
const _tabs = {
  'Home': 'Made for your body',
  'Learn': 'Your waltz',
  'Dance': 'This is an example. Your camera is off.',
  'Together': 'Dance partners near you',
  'Me': 'Since you started',
};

Future<void> _pumpApp(
  WidgetTester tester, {
  Size size = const Size(360, 740),
  double textScale = 1,
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(
    ProviderScope(child: DanceMateApp(theme: AppTheme.build())),
  );
  await tester.pumpAndSettle();
}

/// The label in the bottom bar, which is drawn after the screen.
Finder _tab(String label) => find.text(label).last;

void main() {
  testWidgets('opens on Home', (tester) async {
    await _pumpApp(tester);
    expect(find.text(_tabs['Home']!), findsOneWidget);
  });

  testWidgets('every tab opens its own screen', (tester) async {
    await _pumpApp(tester);
    for (final MapEntry(key: tab, value: content) in _tabs.entries) {
      await tester.tap(_tab(tab));
      await tester.pumpAndSettle();
      expect(find.text(content), findsOneWidget, reason: tab);
      for (final other in _tabs.values.where((text) => text != content)) {
        expect(find.text(other), findsNothing, reason: '$other on $tab');
      }
    }
  });

  testWidgets('Start on Home opens the Dance tab', (tester) async {
    await _pumpApp(tester);
    await tester.tap(find.text('Start · 12 min'));
    await tester.pumpAndSettle();
    expect(find.text(_tabs['Dance']!), findsOneWidget);
  });

  testWidgets('unfinished actions say they are coming soon', (tester) async {
    await _pumpApp(tester);
    await tester.tap(find.text('Alerts'));
    await tester.pump();
    expect(find.text('Coming soon: alerts'), findsOneWidget);
  });

  // An overflowing layout throws, which fails the test.
  for (final scale in [1.0, 1.5, 2.0]) {
    testWidgets('every tab fits a small phone at ${scale}x text', (
      tester,
    ) async {
      await _pumpApp(tester, size: const Size(320, 640), textScale: scale);
      for (final tab in _tabs.keys) {
        await tester.tap(_tab(tab));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: tab);
      }
    });
  }

  // Text wraps at different points on each width, so check a range of them.
  testWidgets('every tab fits phones from 320 to 500 wide', (tester) async {
    await _pumpApp(tester);
    for (final tab in _tabs.keys) {
      await tester.tap(_tab(tab));
      for (var width = 320.0; width <= 500; width += 2) {
        tester.view.physicalSize = Size(width, 740);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$tab at $width');
      }
    }
  });

  testWidgets('every tab meets the accessibility baseline', (tester) async {
    final semantics = tester.ensureSemantics();
    // Tall enough to lay out each whole screen without scrolling.
    await _pumpApp(tester, size: const Size(390, 2400));
    for (final tab in _tabs.keys) {
      await tester.tap(_tab(tab));
      await tester.pumpAndSettle();
      await expectLater(
        tester,
        meetsGuideline(
          const MinimumTapTargetGuideline(
            size: Size(AppSizes.minTap, AppSizes.minTap),
            link: 'docs/plan.md',
          ),
        ),
        reason: tab,
      );
      await expectLater(
        tester,
        meetsGuideline(labeledTapTargetGuideline),
        reason: tab,
      );
    }
    semantics.dispose();
  });

  testWidgets('stars and the progress ring are readable aloud', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.build(),
        home: const Column(
          children: [
            StarRating(stars: 2),
            ProgressRing(progress: 3 / 8, value: '3/8', label: 'lessons'),
          ],
        ),
      ),
    );
    expect(find.bySemanticsLabel('2 of 3 stars'), findsOneWidget);
    expect(find.bySemanticsLabel('3/8\nlessons'), findsOneWidget);
    semantics.dispose();
  });
}
