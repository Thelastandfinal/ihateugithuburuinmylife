import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'app_card.dart';

/// A large card the user taps to choose. Chosen cards get a rose outline and
/// a tick.
class SelectCard extends StatelessWidget {
  const SelectCard({
    super.key,
    required this.icon,
    required this.gradient,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
    this.oneOfMany = false,
  });

  final IconData icon;
  final Gradient gradient;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  /// Whether choosing this card clears the others, for screen readers.
  final bool oneOfMany;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return MergeSemantics(
      child: Semantics(
        checked: selected,
        inMutuallyExclusiveGroup: oneOfMany,
        child: Material(
          color: Colors.white,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.cardRadius),
            side: BorderSide(
              color: selected ? AppColors.rose : AppColors.track,
              width: 3,
            ),
          ),
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GradientIcon(icon, gradient: gradient),
                      Icon(
                        selected
                            ? Icons.check_circle_rounded
                            : Icons.circle_outlined,
                        color: selected ? AppColors.rose : AppColors.muted,
                        size: 32,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(title, style: text.titleMedium),
                  Text(subtitle, style: text.bodyMedium),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
