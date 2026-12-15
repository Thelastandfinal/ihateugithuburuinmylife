import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/sample_data.dart';
import '../../router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/widgets.dart';

/// Progress, badges and who it is shared with.
class MeScreen extends ConsumerWidget {
  const MeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(sampleDataProvider);
    final text = Theme.of(context).textTheme;
    return ScreenList(
      children: [
        Row(
          children: [
            Avatar(data.name, size: 76),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data.name, style: text.headlineMedium),
                  Text(
                    'Dancing since ${data.dancingSince}',
                    style: text.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
        _MonthCard(data: data),
        const SectionHeader('Since you started'),
        const _GainCard(
          icon: Icons.back_hand_rounded,
          gradient: AppGradients.blue,
          label: 'Arm reach',
          value: '+14°',
          progress: 0.78,
        ),
        const _GainCard(
          icon: Icons.balance_rounded,
          gradient: AppGradients.teal,
          label: 'Steadiness',
          value: '+20%',
          progress: 0.84,
        ),
        const _GainCard(
          icon: Icons.psychology_rounded,
          gradient: AppGradients.purple,
          label: 'Steps remembered',
          value: '5 of 6',
          progress: 5 / 6,
        ),
        const SectionHeader('Badges'),
        const AdaptiveGrid(
          minItemWidth: 130,
          maxColumns: 2,
          children: [
            _Badge(Icons.crop_square_rounded, 'First box', AppGradients.orange),
            _Badge(
              Icons.local_fire_department_rounded,
              '10 days',
              AppGradients.rose,
            ),
            _Badge(Icons.groups_rounded, 'Tea dancer', AppGradients.green),
            _Badge(Icons.lock_rounded, 'Turn box', null),
          ],
        ),
        AppCard(
          child: Row(
            children: [
              const GradientIcon(
                Icons.family_restroom_rounded,
                gradient: AppGradients.purple,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(data.sharedWith, style: text.titleMedium),
                    Text(data.sharedDetail, style: text.bodyMedium),
                  ],
                ),
              ),
            ],
          ),
        ),
        SecondaryButton(
          label: 'Change comfort profile',
          icon: Icons.tune_rounded,
          onPressed: () => context.push(Routes.comfortProfile),
        ),
        SecondaryButton(
          label: 'Settings',
          icon: Icons.settings_rounded,
          onPressed: () => showComingSoon(context, 'settings'),
        ),
      ],
    );
  }
}

class _MonthCard extends StatelessWidget {
  const _MonthCard({required this.data});

  final SampleData data;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final onDark = text.bodyLarge!.copyWith(color: Colors.white);
    return AppCard(
      gradient: AppGradients.plum,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 20,
            runSpacing: 10,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.monthlyTime,
                    style: text.displaySmall!.copyWith(color: Colors.white),
                  ),
                  Text('danced this month', style: onDark),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${data.streakDays}',
                    style: text.displaySmall!.copyWith(color: AppColors.gold),
                  ),
                  Text('day streak', style: onDark),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            spacing: 6,
            children: [
              for (final (day, status) in data.week)
                Expanded(
                  child: _DayCell(day: day, status: status),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({required this.day, required this.status});

  final String day;
  final DayStatus status;

  @override
  Widget build(BuildContext context) {
    final (color, icon, label) = switch (status) {
      DayStatus.danced => (AppColors.rose, Icons.check_rounded, 'danced'),
      DayStatus.rested => (
        const Color(0x33FFFFFF),
        Icons.coffee_rounded,
        'rest day',
      ),
      DayStatus.upcoming => (const Color(0x1AFFFFFF), null, 'still to come'),
    };
    return Semantics(
      label: '$day, $label',
      excludeSemantics: true,
      child: Column(
        spacing: 6,
        children: [
          Container(
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: icon == null
                ? null
                : Icon(icon, color: Colors.white, size: 24),
          ),
          FittedBox(
            child: Text(
              day,
              style: Theme.of(context).textTheme.bodyLarge!
                  .copyWith(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class _GainCard extends StatelessWidget {
  const _GainCard({
    required this.icon,
    required this.gradient,
    required this.label,
    required this.value,
    required this.progress,
  });

  final IconData icon;
  final Gradient gradient;
  final String label;
  final String value;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return MergeSemantics(
      child: AppCard(
        child: Row(
          children: [
            GradientIcon(icon, gradient: gradient),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    spacing: 12,
                    children: [
                      Text(label, style: text.titleMedium),
                      Text(value, style: text.labelLarge),
                    ],
                  ),
                  GradientBar(progress: progress, gradient: gradient),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge(this.icon, this.label, this.gradient);

  final IconData icon;
  final String label;

  /// Null while the badge is still locked.
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    final locked = gradient == null;
    final text = Theme.of(context).textTheme;
    return MergeSemantics(
      child: AppCard(
        child: Column(
          spacing: 10,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: locked ? AppColors.track : null,
                gradient: gradient,
              ),
              child: Icon(
                icon,
                size: 32,
                color: locked ? AppColors.muted : Colors.white,
              ),
            ),
            Text(
              label,
              textAlign: TextAlign.center,
              style: text.titleMedium!.copyWith(
                color: locked ? AppColors.muted : null,
              ),
            ),
            if (locked) Text('Not yet', style: text.bodyMedium),
          ],
        ),
      ),
    );
  }
}
