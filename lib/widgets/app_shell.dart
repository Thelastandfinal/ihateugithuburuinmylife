import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// The frame around every tab: the current screen plus the bottom bar.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: shell,
      bottomNavigationBar: AppBottomBar(
        currentIndex: shell.currentIndex,
        onTap: (index) =>
            shell.goBranch(index, initialLocation: index == shell.currentIndex),
      ),
    );
  }
}

/// Five tabs with a raised Dance button in the centre.
class AppBottomBar extends StatelessWidget {
  const AppBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _tabs = [
    (Icons.home_rounded, 'Home'),
    (Icons.directions_walk_rounded, 'Learn'),
    (Icons.music_note_rounded, 'Dance'),
    (Icons.groups_rounded, 'Together'),
    (Icons.person_rounded, 'Me'),
  ];
  static const _danceIndex = 2;

  /// How far the Dance button rises above the bar.
  static const _lift = 22.0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(
          top: _lift,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Color(0xFFFFFDFB),
              border: Border(top: BorderSide(color: AppColors.track)),
            ),
          ),
        ),
        SafeArea(
          top: false,
          // Tab labels sit in fixed-width slots, so cap how far they grow.
          child: MediaQuery.withClampedTextScaling(
            maxScaleFactor: 1.3,
            child: Material(
              type: MaterialType.transparency,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (final (index, (icon, label)) in _tabs.indexed)
                    Expanded(
                      child: _Tab(
                        icon: icon,
                        label: label,
                        selected: index == currentIndex,
                        raised: index == _danceIndex,
                        onTap: () => onTap(index),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.icon,
    required this.label,
    required this.selected,
    required this.raised,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final bool raised;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.rose : AppColors.muted;
    return MergeSemantics(
      child: Semantics(
        button: true,
        selected: selected,
        child: InkResponse(
          onTap: onTap,
          radius: 44,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(2, 6, 2, 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (raised)
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      gradient: AppGradients.rose,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x55B8285F),
                          blurRadius: 16,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Icon(icon, color: Colors.white, size: 34),
                  )
                else
                  Icon(icon, color: color, size: 34),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    maxLines: 1,
                    style: Theme.of(context).textTheme.titleMedium!
                        .copyWith(fontSize: 16, color: color),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
