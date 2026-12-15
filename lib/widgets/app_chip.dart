import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// A rounded label. With [onTap] it becomes a choice the user can press.
class AppChip extends StatelessWidget {
  const AppChip(
    this.label, {
    super.key,
    this.icon,
    this.dotColor,
    this.background = Colors.white,
    this.foreground = AppColors.ink,
    this.selected = false,
    this.onTap,
  });

  /// For use on top of photos and dark screens.
  const AppChip.onDark(
    this.label, {
    super.key,
    this.icon,
    this.dotColor,
    this.onTap,
  }) : background = const Color(0xB32A1A24),
       foreground = Colors.white,
       selected = false;

  final String label;
  final IconData? icon;
  final Color? dotColor;
  final Color background;
  final Color foreground;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? Colors.white : foreground;
    final content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dotColor != null) ...[
            Icon(Icons.circle, size: 12, color: dotColor),
            const SizedBox(width: 8),
          ],
          if (icon != null) ...[
            Icon(icon, size: 22, color: color),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Text(
              label,
              style: Theme.of(context).textTheme.titleMedium!
                  .copyWith(fontSize: 18, color: color),
            ),
          ),
        ],
      ),
    );
    final tappable = onTap != null;
    final chip = Material(
      color: selected ? AppColors.ink : background,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: tappable
          ? InkWell(
              onTap: onTap,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: AppSizes.minTap),
                child: Align(widthFactor: 1, heightFactor: 1, child: content),
              ),
            )
          : content,
    );
    if (!tappable) return chip;
    return MergeSemantics(
      child: Semantics(button: true, selected: selected, child: chip),
    );
  }
}
