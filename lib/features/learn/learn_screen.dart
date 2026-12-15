import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/comfort_profile.dart';
import '../../data/sample_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/widgets.dart';

/// The Waltz path: level progress and the list of lessons.
class LearnScreen extends ConsumerWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(sampleDataProvider);
    final text = Theme.of(context).textTheme;
    final position = ref.watch(comfortProfileProvider)?.position;
    void filterSoon() => showComingSoon(context, 'lesson filters');

    return ScreenList(
      children: [
        Semantics(
          header: true,
          child: Text('Your waltz', style: text.headlineLarge),
        ),
        AppCard(
          child: Row(
            children: [
              ProgressRing(
                progress: data.lessonsDone / data.lessons.length,
                value: '${data.lessonsDone}/${data.lessons.length}',
                label: 'lessons',
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Level 1', style: text.bodyMedium),
                    Text(data.levelTitle, style: text.titleMedium),
                    Text(data.levelPace, style: text.bodyMedium),
                  ],
                ),
              ),
            ],
          ),
        ),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            AppChip(
              'Standing',
              selected: position == DancePosition.standing,
              onTap: filterSoon,
            ),
            AppChip(
              'Seated',
              icon: Icons.chair_rounded,
              selected: position == DancePosition.seated,
              onTap: filterSoon,
            ),
            AppChip(
              'With partner',
              icon: Icons.people_rounded,
              onTap: filterSoon,
            ),
          ],
        ),
        Column(
          children: [
            for (final lesson in data.lessons)
              _PathRow(
                lesson: lesson,
                isLast: lesson == data.lessons.last,
                child: lesson.status == LessonStatus.current
                    ? _CurrentLessonCard(lesson: lesson, data: data)
                    : _LessonCard(lesson: lesson),
              ),
          ],
        ),
      ],
    );
  }
}

/// A lesson with its numbered dot and the line down to the next one.
class _PathRow extends StatelessWidget {
  const _PathRow({
    required this.lesson,
    required this.isLast,
    required this.child,
  });

  final Lesson lesson;
  final bool isLast;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final done = lesson.status == LessonStatus.done;
    return MatchHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              const SizedBox(height: 10),
              _PathDot(lesson: lesson),
              Expanded(
                child: isLast
                    ? const SizedBox.shrink()
                    : Container(
                        width: 4,
                        margin: const EdgeInsets.only(top: 4),
                        color: done ? AppColors.rose : AppColors.track,
                      ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}

class _PathDot extends StatelessWidget {
  const _PathDot({required this.lesson});

  final Lesson lesson;

  @override
  Widget build(BuildContext context) {
    final (gradient, child, label) = switch (lesson.status) {
      LessonStatus.done => (
        AppGradients.green,
        const Icon(Icons.check_rounded, color: Colors.white, size: 30),
        'Done',
      ),
      LessonStatus.current => (
        AppGradients.rose,
        Text(
          '${lesson.number}',
          textScaler: TextScaler.noScaling,
          style: Theme.of(context).textTheme.titleMedium!
              .copyWith(fontSize: 24, color: Colors.white),
        ),
        'Current lesson',
      ),
      LessonStatus.locked => (
        null,
        const Icon(Icons.lock_rounded, color: AppColors.muted, size: 26),
        'Locked',
      ),
    };
    return Semantics(
      label: label,
      excludeSemantics: true,
      child: Container(
        width: 52,
        height: 52,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: gradient == null ? AppColors.track : null,
          gradient: gradient,
        ),
        child: child,
      ),
    );
  }
}

class _LessonCard extends StatelessWidget {
  const _LessonCard({required this.lesson});

  final Lesson lesson;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final locked = lesson.status == LessonStatus.locked;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            lesson.title,
            style: text.titleMedium!.copyWith(
              color: locked ? AppColors.muted : null,
            ),
          ),
          Text(lesson.subtitle, style: text.bodyMedium),
          if (!locked) ...[
            const SizedBox(height: 6),
            StarRating(stars: lesson.stars),
          ],
        ],
      ),
    );
  }
}

class _CurrentLessonCard extends StatelessWidget {
  const _CurrentLessonCard({required this.lesson, required this.data});

  final Lesson lesson;
  final SampleData data;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PhotoPlaceholder(
            icon: Icons.directions_walk_rounded,
            radius: 0,
            child: Container(
              height: 130,
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(12),
              child: AppChip.onDark(
                data.currentLessonLength,
                icon: Icons.videocam_rounded,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 10,
              children: [
                Text(lesson.title, style: text.titleMedium),
                GradientBar(progress: data.currentLessonProgress),
                Text(
                  '${(data.currentLessonProgress * 100).round()}% watched',
                  style: text.bodyMedium,
                ),
                PrimaryButton(
                  label: 'Play lesson',
                  icon: Icons.play_arrow_rounded,
                  onPressed: () => showComingSoon(context, 'lesson videos'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
