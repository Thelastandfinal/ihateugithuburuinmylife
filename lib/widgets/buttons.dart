import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// The one main action on a screen: large, rose gradient, white text.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => _ButtonBox(
    label: label,
    icon: icon,
    onPressed: onPressed,
    foreground: Colors.white,
    decoration: BoxDecoration(
      gradient: AppGradients.rose,
      borderRadius: BorderRadius.circular(20),
    ),
  );
}

/// A quieter action: blush background, rose text.
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => _ButtonBox(
    label: label,
    icon: icon,
    onPressed: onPressed,
    foreground: AppColors.rose,
    decoration: BoxDecoration(
      color: AppColors.blush,
      borderRadius: BorderRadius.circular(20),
    ),
  );
}

class _ButtonBox extends StatelessWidget {
  const _ButtonBox({
    required this.label,
    required this.icon,
    required this.onPressed,
    required this.foreground,
    required this.decoration,
  });

  final String label;
  final IconData? icon;
  final VoidCallback onPressed;
  final Color foreground;
  final BoxDecoration decoration;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Semantics(
        button: true,
        child: Material(
          type: MaterialType.transparency,
          child: Ink(
            decoration: decoration,
            child: InkWell(
              onTap: onPressed,
              borderRadius: BorderRadius.circular(20),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 60),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (icon != null) ...[
                        Icon(icon, color: foreground, size: 26),
                        const SizedBox(width: 8),
                      ],
                      Flexible(
                        child: Text(
                          label,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.labelLarge!
                              .copyWith(color: foreground),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
