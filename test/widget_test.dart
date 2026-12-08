import 'package:flutter_test/flutter_test.dart';
import 'package:project_app/main.dart';

void main() {
  testWidgets('Project App opens to a blank page', (WidgetTester tester) async {
    await tester.pumpWidget(const ProjectApp());

    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.text('Project App'), findsNothing);
  });
}
