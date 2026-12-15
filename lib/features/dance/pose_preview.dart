import 'package:material_ui/material_ui.dart';

import '../../theme/app_theme.dart';

/// A drawn dancer with the skeleton and joint labels from the mock.
class PosePreview extends StatelessWidget {
  const PosePreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label:
          'Example dancer. Left frame arm and tall spine are good. '
          'Right elbow is 12 degrees low.',
      excludeSemantics: true,
      child: AspectRatio(
        aspectRatio: 0.95,
        // Labels are pinned to joints, so cap how far they grow.
        child: MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.15,
          child: const CustomPaint(
            painter: _SkeletonPainter(),
            child: Stack(
              children: [
                _JointLabel('✓ Left frame arm', Alignment(1, -0.72)),
                _JointLabel(
                  '↑ Right elbow 12° low',
                  Alignment(-1, 0.02),
                  needsWork: true,
                ),
                _JointLabel('✓ Tall spine', Alignment(0.95, 0.3)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _JointLabel extends StatelessWidget {
  const _JointLabel(this.text, this.alignment, {this.needsWork = false});

  final String text;
  final Alignment alignment;
  final bool needsWork;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: needsWork ? AppColors.gold : AppColors.green,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          text,
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
            fontSize: 18,
            color: needsWork ? AppColors.ink : Colors.white,
          ),
        ),
      ),
    );
  }
}

class _SkeletonPainter extends CustomPainter {
  const _SkeletonPainter();

  // Joint positions as fractions of the canvas, traced from the mock.
  static const _head = Offset(0.5, 0.1);
  static const _neck = Offset(0.5, 0.2);
  static const _shoulderR = Offset(0.38, 0.26);
  static const _shoulderL = Offset(0.62, 0.24);
  static const _elbowR = Offset(0.25, 0.36);
  static const _wristR = Offset(0.11, 0.39);
  static const _elbowL = Offset(0.77, 0.31);
  static const _wristL = Offset(0.92, 0.35);
  static const _hipR = Offset(0.43, 0.56);
  static const _hipL = Offset(0.57, 0.56);
  static const _kneeR = Offset(0.42, 0.75);
  static const _kneeL = Offset(0.56, 0.75);
  static const _ankleR = Offset(0.35, 0.95);
  static const _ankleL = Offset(0.58, 0.95);

  static const _good = [
    (_head, _neck),
    (_shoulderR, _shoulderL),
    (_shoulderL, _elbowL),
    (_elbowL, _wristL),
    (_shoulderR, _hipR),
    (_shoulderL, _hipL),
    (_hipR, _hipL),
    (_hipR, _kneeR),
    (_kneeR, _ankleR),
    (_hipL, _kneeL),
    (_kneeL, _ankleL),
  ];
  static const _needsWork = [(_shoulderR, _elbowR), (_elbowR, _wristR)];

  @override
  void paint(Canvas canvas, Size size) {
    Offset at(Offset p) => Offset(p.dx * size.width, p.dy * size.height);

    void drawBones(List<(Offset, Offset)> bones, double width, Color? color) {
      final paint = Paint()
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round
        ..color = color ?? Colors.white;
      for (final (a, b) in bones) {
        canvas.drawLine(at(a), at(b), paint);
      }
    }

    // A soft body shape behind the skeleton.
    const body = Color(0xFF80645A);
    drawBones([..._good, ..._needsWork], size.width * 0.085, body);
    final fill = Paint()..color = body;
    canvas.drawPath(
      Path()..addPolygon(
        [_shoulderR, _shoulderL, _hipL, _hipR].map(at).toList(),
        true,
      ),
      fill,
    );
    canvas.drawCircle(at(_head), size.width * 0.075, fill);

    drawBones(_good, 6, AppColors.teal);
    drawBones(_needsWork, 6, AppColors.gold);

    final joints = {
      for (final (a, b) in [..._good, ..._needsWork]) ...[a, b],
    }..remove(_neck);
    for (final joint in joints) {
      canvas.drawCircle(at(joint), 9, Paint()..color = AppColors.ink);
      canvas.drawCircle(at(joint), 7, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(_SkeletonPainter old) => false;
}
