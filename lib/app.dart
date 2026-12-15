import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'router.dart';
import 'theme/app_theme.dart';

class DanceMateApp extends ConsumerWidget {
  const DanceMateApp({super.key, this.theme});

  /// Overrides the app theme. Tests use this to avoid downloading fonts.
  final ThemeData? theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'DanceMate',
      debugShowCheckedModeBanner: false,
      theme: theme ?? AppTheme.light(),
      routerConfig: ref.watch(routerProvider),
    );
  }
}
