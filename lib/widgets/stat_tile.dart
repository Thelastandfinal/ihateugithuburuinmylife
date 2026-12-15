import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'app_card.dart';

/// One big number with a short label under it.
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.value,
    required this.label,
    this.suffix = '',
    this.color = AppColors.ink,
  });

  final String value;
  final String suffix;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return MergeSemantics(
      child: AppCard(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text.rich(
              TextSpan(
                text: value,
                style: text.displaySmall!.copyWith(color: color),
                children: [TextSpan(text: suffix, style: text.bodyMedium)],
              ),
            ),
            Text(label, style: text.bodyMedium),
          ],
        ),
      ),
    );
  }
}
