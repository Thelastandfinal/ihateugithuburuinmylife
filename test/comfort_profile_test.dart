import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project_app/data/comfort_profile.dart';
import 'package:project_app/data/recommendations.dart';
import 'package:project_app/theme/app_theme.dart';
import 'package:project_app/widgets/widgets.dart';

import 'helpers.dart';

const _welcome = 'Welcome to DanceMate';
const _body = 'How does your body feel these days?';
const _position = 'How do you prefer to dance?';

bool _chipSelected(WidgetTester tester, String label) =>
    tester.widget<AppChip>(find.widgetWithText(AppChip, label)).selected;

void main() {
  group('first launch', () {
    setUp(resetStorage);

    testWidgets('Seated and Sore knees change what Home recommends', (
      tester,
    ) async {
      await launchApp(tester);
      expect(find.text(_welcome), findsOneWidget);
      await tapText(tester, 'Continue');
      expect(find.text(_body), findsOneWidget);
      await tapText(tester, 'Sore knees');
      await tapText(tester, 'Continue');
      expect(find.textContaining('not medical treatment'), findsOneWidget);
      await tapText(tester, 'Seated');
      await tapText(tester, 'Continue');

      expect(find.text('Seated sway'), findsOneWidget);
      expect(find.text('Waltz warm-up'), findsNothing);

      await tester.tap(tabLabel('Learn'));
      await tester.pumpAndSettle();
      expect(_chipSelected(tester, 'Seated'), isTrue);
      expect(_chipSelected(tester, 'Standing'), isFalse);

      // Answers are still there the next time the app opens.
      await launchApp(tester);
      expect(find.text(_welcome), findsNothing);
      expect(find.text('Seated sway'), findsOneWidget);
    });

    testWidgets('asks for a position before finishing', (tester) async {
      await launchApp(tester);
      await tapText(tester, 'Continue');
      await tapText(tester, 'Continue');
      await tapText(tester, 'Continue');
      expect(find.text(_position), findsOneWidget);
      expect(find.text('Please choose one to continue.'), findsOneWidget);
    });

    testWidgets("the phone's back button returns to the last step", (
      tester,
    ) async {
      await launchApp(tester);
      await tapText(tester, 'Continue');
      await tapText(tester, 'Memory');
      await tapText(tester, 'Continue');
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text(_body), findsOneWidget);
      final memory = tester.widget<SelectCard>(
        find.widgetWithText(SelectCard, 'Memory'),
      );
      expect(memory.selected, isTrue);
    });

    for (final scale in [1.0, 2.0]) {
      testWidgets('every step fits a small phone at ${scale}x text', (
        tester,
      ) async {
        await launchApp(tester, size: const Size(320, 640), textScale: scale);
        for (final title in [_welcome, _body, _position]) {
          expect(find.text(title), findsOneWidget);
          expect(tester.takeException(), isNull, reason: title);
          await tapText(tester, 'Continue');
        }
      });
    }

    testWidgets('every step meets the accessibility baseline', (tester) async {
      final semantics = tester.ensureSemantics();
      await launchApp(tester, size: const Size(390, 1400));
      for (final title in [_welcome, _body, _position]) {
        expect(find.text(title), findsOneWidget);
        await expectLater(
          tester,
          meetsGuideline(
            const MinimumTapTargetGuideline(
              size: Size(AppSizes.minTap, AppSizes.minTap),
              link: 'docs/plan.md',
            ),
          ),
        );
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await tapText(tester, 'Continue');
      }
      semantics.dispose();
    });
  });

  testWidgets('answers can be changed from Me', (tester) async {
    resetStorage(
      const ComfortProfile(
        conditions: {BodyCondition.stiffHands},
        position: DancePosition.standing,
      ),
    );
    await launchApp(tester);
    expect(find.text('Soft hands'), findsOneWidget);

    await tester.tap(tabLabel('Me'));
    await tester.pumpAndSettle();
    await tapText(tester, 'Change comfort profile');
    expect(find.text(_body), findsOneWidget);
    await tapText(tester, 'Stiff hands');
    await tapText(tester, 'Balance');
    await tapText(tester, 'Continue');
    await tapText(tester, 'Seated');
    await tapText(tester, 'Continue');

    await tester.tap(tabLabel('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Steady in your chair'), findsOneWidget);
    expect(find.text('Soft hands'), findsNothing);
  });

  test('every profile gets at least two suitable sessions', () {
    for (final position in DancePosition.values) {
      for (var bits = 0; bits < 1 << BodyCondition.values.length; bits++) {
        final conditions = {
          for (final condition in BodyCondition.values)
            if (bits & (1 << condition.index) != 0) condition,
        };
        final items = recommendFor(
          ComfortProfile(conditions: conditions, position: position),
        );
        expect(items.length, greaterThanOrEqualTo(2));
        expect(items.every((i) => i.positions.contains(position)), isTrue);
        expect(items.map((i) => i.helps), containsAll(conditions));
      }
    }
  });

  test('a saved profile that cannot be read is asked for again', () {
    for (final broken in [null, '', '[]', '{}', '{"position":"flying"}']) {
      expect(ComfortProfile.tryParse(broken), isNull, reason: broken);
    }
    expect(
      ComfortProfile.tryParse('{"conditions":["wings"],"position":"seated"}'),
      isNull,
    );
  });
}
