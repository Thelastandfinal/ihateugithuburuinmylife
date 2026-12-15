import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/sample_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/widgets.dart';
import 'pose_preview.dart';

/// A still example of live pose feedback. The camera arrives in slice A5 and
/// real feedback in Beta.
class DanceScreen extends ConsumerWidget {
  const DanceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(sampleDataProvider);
    final text = Theme.of(context).textTheme;
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF5A4238), Color(0xFF2A1A1C)],
        ),
      ),
      child: ScreenList(
        children: [
          Semantics(
            header: true,
            child: Text(
              'Dance',
              style: text.headlineLarge!.copyWith(color: Colors.white),
            ),
          ),
          Text(
            'This is an example. Your camera is off.',
            style: text.bodyLarge!.copyWith(color: Colors.white),
          ),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _CountRow(current: data.currentCount),
              AppChip.onDark(data.sessionTime, icon: Icons.timer_rounded),
              AppChip.onDark(
                'Teacher ${data.teacher}',
                icon: Icons.person_rounded,
              ),
            ],
          ),
          const PosePreview(),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              AppChip.onDark('On the beat', dotColor: AppColors.mint),
              AppChip.onDark('Frame', dotColor: AppColors.gold),
              AppChip.onDark('Feet', dotColor: AppColors.mint),
            ],
          ),
          AppCard(
            child: Row(
              children: [
                const GradientIcon(
                  Icons.volume_up_rounded,
                  gradient: AppGradients.rose,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 4,
                    children: [
                      Text(data.danceTip, style: text.titleMedium),
                      Text(
                        'Box ${data.currentBox} of ${data.totalBoxes} · '
                        'chair is in reach',
                        style: text.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          _BoxProgress(current: data.currentBox, total: data.totalBoxes),
          PrimaryButton(
            label: 'Try it with my camera',
            icon: Icons.photo_camera_rounded,
            onPressed: () =>
                showComingSoon(context, 'dancing with your camera'),
          ),
        ],
      ),
    );
  }
}

/// The 1-2-3 waltz count with the current beat highlighted.
class _CountRow extends StatelessWidget {
  const _CountRow({required this.current});

  final int current;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Count $current of 3',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          for (var beat = 1; beat <= 3; beat++)
            Container(
              width: 56,
              height: 56,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: beat == current ? Colors.white : const Color(0x33FFFFFF),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                '$beat',
                textScaler: TextScaler.noScaling,
                style: Theme.of(context).textTheme.labelLarge!.copyWith(
                  fontSize: 28,
                  color: beat == current ? AppColors.rose : Colors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// One segment per box: finished, current and still to come.
class _BoxProgress extends StatelessWidget {
  const _BoxProgress({required this.current, required this.total});

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 6,
      children: [
        for (var box = 1; box <= total; box++)
          Expanded(
            child: Container(
              height: 8,
              decoration: BoxDecoration(
                color: switch (box.compareTo(current)) {
                  < 0 => Colors.white,
                  0 => AppColors.roseLight,
                  _ => const Color(0x4DFFFFFF),
                },
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
      ],
    );
  }
}
