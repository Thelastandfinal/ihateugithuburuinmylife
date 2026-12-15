import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// A circular progress ring with [value] and [label] in the middle.
class ProgressRing extends StatelessWidget {
  const ProgressRing({
    super.key,
    required this.progress,
    required this.value,
    required this.label,
    this.size = 112,
  });

  /// From 0 to 1.
  final double progress;
  final String value;
  final String label;
  final double size;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return MergeSemantics(
      child: CustomPaint(
        painter: _RingPainter(progress.clamp(0, 1)),
        child: SizedBox.square(
          dimension: size,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: FittedBox(
              child: Column(
                children: [
                  Text(value, style: text.displaySmall!.copyWith(height: 1.1)),
                  Text(label, style: text.bodyMedium),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 12.0;
    final rect = (Offset.zero & size).deflate(stroke / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = AppColors.track;
    canvas.drawArc(rect, 0, 2 * math.pi, false, paint);
    if (progress == 0) return;
    paint
      ..color = Colors.white
      ..shader = AppGradients.rose.createShader(rect);
    canvas.drawArc(rect, -math.pi / 2, 2 * math.pi * progress, false, paint);
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.progress != progress;
}

/// A straight progress bar with a gradient fill.
class GradientBar extends StatelessWidget {
  const GradientBar({
    super.key,
    required this.progress,
    this.gradient = AppGradients.rose,
  });

  /// From 0 to 1.
  final double progress;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(5);
    return Container(
      height: 10,
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(color: AppColors.track, borderRadius: radius),
      child: FractionallySizedBox(
        widthFactor: progress.clamp(0, 1),
        heightFactor: 1,
        child: DecoratedBox(
          decoration: BoxDecoration(gradient: gradient, borderRadius: radius),
        ),
      ),
    );
  }
}

/// Filled and empty stars, read aloud as "2 of 3 stars".
class StarRating extends StatelessWidget {
  const StarRating({super.key, required this.stars, this.max = 3});

  final int stars;
  final int max;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$stars of $max stars',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < max; i++)
            Icon(
              i < stars ? Icons.star_rounded : Icons.star_outline_rounded,
              color: AppColors.star,
              size: 26,
            ),
        ],
      ),
    );
  }
}
