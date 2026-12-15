import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Stands in for a lesson or event photo until real ones are filmed.
class PhotoPlaceholder extends StatelessWidget {
  const PhotoPlaceholder({
    super.key,
    required this.icon,
    required this.child,
    this.gradient = AppGradients.plum,
    this.radius = AppSizes.cardRadius,
  });

  final IconData icon;
  final Gradient gradient;
  final double radius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            top: -10,
            child: Icon(icon, size: 190, color: const Color(0x1FFFFFFF)),
          ),
          child,
        ],
      ),
    );
  }
}

/// A round portrait with the person's initial.
class Avatar extends StatelessWidget {
  const Avatar(this.name, {super.key, this.size = 60});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          gradient: AppGradients.purple,
          shape: BoxShape.circle,
        ),
        child: Text(
          name.characters.first,
          textScaler: TextScaler.noScaling,
          style: Theme.of(context).textTheme.headlineSmall!
              .copyWith(fontSize: size * 0.45, color: Colors.white),
        ),
      ),
    );
  }
}
