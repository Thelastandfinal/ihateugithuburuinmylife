import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:project_app/app.dart';
import 'package:project_app/data/comfort_profile.dart';
import 'package:project_app/theme/app_theme.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

const standingProfile = ComfortProfile(position: DancePosition.standing);

/// Empties the phone's storage, then saves [profile] if there is one.
void resetStorage([ComfortProfile? profile]) {
  SharedPreferencesAsyncPlatform
      .instance = InMemorySharedPreferencesAsync.withData({
    if (profile != null) ComfortProfileNotifier.storageKey: profile.encode(),
  });
}

/// Starts the app fresh from whatever is in storage.
Future<void> launchApp(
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
  final preferences = await openPreferences();
  await tester.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      overrides: [preferencesProvider.overrideWithValue(preferences)],
      child: DanceMateApp(theme: AppTheme.build()),
    ),
  );
  await tester.pumpAndSettle();
}

/// The label in the bottom bar, which is drawn after the screen.
Finder tabLabel(String label) => find.text(label).last;

Future<void> tapText(WidgetTester tester, String text) async {
  await tester.ensureVisible(find.text(text));
  await tester.pumpAndSettle();
  await tester.tap(find.text(text));
  await tester.pumpAndSettle();
}
