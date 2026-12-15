import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project_app/theme/app_theme.dart';
import 'package:project_app/widgets/widgets.dart';

/// Fonts download after the first frame, which changes how text wraps. Rows
/// that match their children's heights must measure again when that happens.
void main() {
  testWidgets('stat tiles resize when the font loads late', (tester) async {
    TextStyle late(TextStyle style) => style.copyWith(fontFamily: 'LateFont');
    Widget app(Key key) => MaterialApp(
      key: key,
      theme: AppTheme.build(heading: late, body: late),
      home: const Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: 360,
          child: AdaptiveGrid(
            minItemWidth: 98,
            maxColumns: 3,
            children: [
              StatTile(value: '46', label: 'minutes'),
              StatTile(value: '4', suffix: '/5', label: 'days danced'),
              StatTile(value: '88', label: 'step score'),
            ],
          ),
        ),
      ),
    );
    double height() => tester.getSize(find.byType(StatTile).first).height;

    await tester.pumpWidget(app(const ValueKey('before')));
    final before = height();

    await tester.runAsync(() async {
      final root = Platform.environment['FLUTTER_ROOT']!;
      final font = File(
        '$root/bin/cache/artifacts/material_fonts/Roboto-Regular.ttf',
      );
      final bytes = await font.readAsBytes();
      final loader = FontLoader('LateFont')
        ..addFont(Future.value(ByteData.sublistView(bytes)));
      await loader.load();
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await tester.pumpAndSettle();
    final after = height();

    await tester.pumpWidget(app(const ValueKey('fresh')));
    expect(height(), isNot(before), reason: 'the new font should change wraps');
    expect(after, height());
  });
}
