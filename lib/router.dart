import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'features/dance/dance_screen.dart';
import 'features/home/home_screen.dart';
import 'features/learn/learn_screen.dart';
import 'features/me/me_screen.dart';
import 'features/together/together_screen.dart';
import 'widgets/app_shell.dart';

abstract final class Routes {
  static const home = '/home';
  static const learn = '/learn';
  static const dance = '/dance';
  static const together = '/together';
  static const me = '/me';
}

final routerProvider = Provider<GoRouter>((ref) {
  StatefulShellBranch tab(String path, Widget screen) => StatefulShellBranch(
    routes: [GoRoute(path: path, builder: (context, state) => screen)],
  );

  final router = GoRouter(
    initialLocation: Routes.home,
    routes: [
      // Branch order must match the tab order in AppBottomBar.
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          tab(Routes.home, const HomeScreen()),
          tab(Routes.learn, const LearnScreen()),
          tab(Routes.dance, const DanceScreen()),
          tab(Routes.together, const TogetherScreen()),
          tab(Routes.me, const MeScreen()),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
