import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/comfort_profile.dart';
import '../../data/recommendations.dart';
import '../../data/sample_data.dart';
import '../../router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/widgets.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(sampleDataProvider);
    final text = Theme.of(context).textTheme;
    return ScreenList(
      children: [
        Row(
          children: [
            Avatar(data.name),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Hello', style: text.bodyMedium),
                  Text(data.name, style: text.headlineMedium),
                ],
              ),
            ),
          ],
        ),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            AppChip(
              '${data.streakDays} day streak',
              icon: Icons.local_fire_department_rounded,
            ),
            AppChip(
              'Alerts',
              icon: Icons.notifications_rounded,
              onTap: () => showComingSoon(context, 'alerts'),
            ),
          ],
        ),
        _TodayCard(data: data, profile: ref.watch(comfortProfileProvider)),
        _MateSaysCard(message: data.mateSays),
        AdaptiveGrid(
          minItemWidth: 98,
          maxColumns: 3,
          children: [
            StatTile(value: '${data.minutesThisWeek}', label: 'minutes'),
            StatTile(
              value: '${data.daysDanced}',
              suffix: '/${data.daysGoal}',
              label: 'days danced',
            ),
            StatTile(
              value: '${data.stepScore}',
              label: 'step score',
              color: AppColors.green,
            ),
          ],
        ),
        const SectionHeader('Made for your body'),
        for (final item in ref.watch(recommendationsProvider))
          _RecommendationCard(item: item),
      ],
    );
  }
}

class _TodayCard extends StatelessWidget {
  const _TodayCard({required this.data, required this.profile});

  final SampleData data;
  final ComfortProfile? profile;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final current = data.lessons.firstWhere(
      (lesson) => lesson.status == LessonStatus.current,
    );
    return PhotoPlaceholder(
      icon: Icons.music_note_rounded,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                const AppChip.onDark(
                  'Today',
                  icon: Icons.calendar_today_rounded,
                ),
                if (profile case final profile?)
                  AppChip.onDark(
                    profile.position.label,
                    dotColor: AppColors.mint,
                  ),
              ],
            ),
            const SizedBox(height: 56),
            Text(
              'Lesson ${current.number} of ${data.lessons.length} · Box step',
              style: text.bodyLarge!.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 4),
            Text(
              data.todayTitle,
              style: text.headlineMedium!.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 16,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                PrimaryButton(
                  label: 'Start · ${data.todayMinutes} min',
                  icon: Icons.play_arrow_rounded,
                  onPressed: () => context.go(Routes.dance),
                ),
                Text(
                  '♪ ${data.todaySong}',
                  style: text.bodyLarge!.copyWith(color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MateSaysCard extends StatelessWidget {
  const _MateSaysCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          Row(
            children: [
              const GradientIcon(
                Icons.favorite_rounded,
                gradient: AppGradients.orange,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mate says',
                      style: text.titleMedium!.copyWith(
                        fontSize: 18,
                        color: AppColors.rose,
                      ),
                    ),
                    Text(message, style: text.bodyLarge),
                  ],
                ),
              ),
            ],
          ),
          SecondaryButton(
            label: 'Listen',
            icon: Icons.volume_up_rounded,
            onPressed: () => showComingSoon(context, 'spoken messages'),
          ),
        ],
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  const _RecommendationCard({required this.item});

  final Recommendation item;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return AppCard(
      child: Row(
        children: [
          const GradientIcon(Icons.spa_rounded, gradient: AppGradients.teal),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title, style: text.titleMedium),
                Text(
                  '${item.reason} · ${item.minutes} min',
                  style: text.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
