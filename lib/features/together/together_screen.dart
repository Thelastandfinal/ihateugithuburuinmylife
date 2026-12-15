import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/sample_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/widgets.dart';

/// Tea dances, nearby partners and news from the family circle.
class TogetherScreen extends ConsumerWidget {
  const TogetherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(sampleDataProvider);
    final text = Theme.of(context).textTheme;
    return ScreenList(
      children: [
        Semantics(
          header: true,
          child: Text('Together', style: text.headlineLarge),
        ),
        _TeaDanceCard(data: data),
        const SectionHeader('Dance partners near you'),
        AdaptiveGrid(
          minItemWidth: 145,
          maxColumns: 2,
          children: [
            for (final partner in data.partners) _PartnerCard(partner: partner),
          ],
        ),
        const SectionHeader('From your circle'),
        AppCard(
          child: Row(
            children: [
              const GradientIcon(
                Icons.emoji_events_rounded,
                gradient: AppGradients.orange,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(data.circleNews, style: text.titleMedium),
                    Text(data.circleNewsTime, style: text.bodyMedium),
                  ],
                ),
              ),
            ],
          ),
        ),
        SecondaryButton(
          label: 'Add family',
          icon: Icons.person_add_rounded,
          onPressed: () => showComingSoon(context, 'your family circle'),
        ),
      ],
    );
  }
}

class _TeaDanceCard extends StatelessWidget {
  const _TeaDanceCard({required this.data});

  final SampleData data;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return PhotoPlaceholder(
      icon: Icons.groups_rounded,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                const AppChip(
                  'Live',
                  icon: Icons.sensors_rounded,
                  background: AppColors.rose,
                  foreground: Colors.white,
                ),
                AppChip.onDark(
                  '${data.teaDancePeople} dancing',
                  icon: Icons.people_rounded,
                ),
              ],
            ),
            const SizedBox(height: 56),
            Text(
              data.teaDanceTitle,
              style: text.headlineMedium!.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 4),
            Text(
              data.teaDanceDetail,
              style: text.bodyLarge!.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: 'Join',
              icon: Icons.videocam_rounded,
              onPressed: () => showComingSoon(context, 'live tea dances'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PartnerCard extends StatelessWidget {
  const _PartnerCard({required this.partner});

  final DancePartner partner;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          Avatar(partner.name, size: 76),
          const SizedBox(height: 10),
          Text(
            '${partner.name}, ${partner.age}',
            textAlign: TextAlign.center,
            style: text.titleMedium,
          ),
          Text(
            'Lesson ${partner.lesson}\n${partner.distance}',
            textAlign: TextAlign.center,
            style: text.bodyMedium,
          ),
          const SizedBox(height: 10),
          SecondaryButton(
            label: 'Invite',
            onPressed: () => showComingSoon(context, 'dance partners'),
          ),
        ],
      ),
    );
  }
}
