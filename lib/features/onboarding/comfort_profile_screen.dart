import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/comfort_profile.dart';
import '../../router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/widgets.dart';

enum _Step { welcome, body, position }

/// Asks how the user's body feels and how they like to dance.
///
/// Runs once on first launch. When opened again from Me, it starts from the
/// saved answers and skips the welcome.
class ComfortProfileScreen extends ConsumerStatefulWidget {
  const ComfortProfileScreen({super.key, this.editing = false});

  final bool editing;

  @override
  ConsumerState<ComfortProfileScreen> createState() =>
      _ComfortProfileScreenState();
}

class _ComfortProfileScreenState extends ConsumerState<ComfortProfileScreen> {
  late final List<_Step> _steps = widget.editing
      ? const [_Step.body, _Step.position]
      : _Step.values;
  late final Set<BodyCondition> _conditions;
  DancePosition? _position;
  int _index = 0;
  bool _askForPosition = false;

  @override
  void initState() {
    super.initState();
    final saved = ref.read(comfortProfileProvider);
    _conditions = {...?saved?.conditions};
    _position = saved?.position;
  }

  void _back() => setState(() => _index--);

  Future<void> _next() async {
    if (_index < _steps.length - 1) {
      setState(() => _index++);
      return;
    }
    final position = _position;
    if (position == null) {
      setState(() => _askForPosition = true);
      return;
    }
    await ref
        .read(comfortProfileProvider.notifier)
        .save(ComfortProfile(conditions: _conditions, position: position));
    if (mounted) context.go(widget.editing ? Routes.me : Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final step = _steps[_index];
    return PopScope(
      // The phone's back button goes back one step before leaving.
      canPop: _index == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        body: ScreenList(
          key: ValueKey(step),
          children: [
            Text(
              'Step ${_index + 1} of ${_steps.length}',
              style: text.bodyMedium,
            ),
            ...switch (step) {
              _Step.welcome => _welcome(text),
              _Step.body => _body(text),
              _Step.position => _positionAndSafety(text),
            },
          ],
        ),
        bottomNavigationBar: SafeArea(
          minimum: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: Row(
            spacing: 12,
            children: [
              if (_index > 0 || widget.editing)
                SecondaryButton(
                  label: 'Back',
                  onPressed: _index > 0 ? _back : () => context.go(Routes.me),
                ),
              Expanded(
                child: PrimaryButton(label: 'Continue', onPressed: _next),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _welcome(TextTheme text) => [
    const Align(
      alignment: Alignment.centerLeft,
      child: GradientIcon(
        Icons.music_note_rounded,
        gradient: AppGradients.rose,
      ),
    ),
    _Title('Welcome to DanceMate'),
    Text('Gentle waltz lessons, at your pace.', style: text.titleMedium),
    Text(
      'Two short questions help us choose dances that feel good for your '
      'body. You can change your answers at any time.',
      style: text.bodyLarge,
    ),
  ];

  List<Widget> _body(TextTheme text) => [
    _Title('How does your body feel these days?'),
    Text(
      'Pick any that apply. If none do, just continue.',
      style: text.bodyLarge,
    ),
    AdaptiveGrid(
      minItemWidth: 140,
      maxColumns: 2,
      children: [
        for (final condition in BodyCondition.values) _conditionCard(condition),
      ],
    ),
  ];

  Widget _conditionCard(BodyCondition condition) {
    final (icon, gradient, title, subtitle) = switch (condition) {
      BodyCondition.stiffHands => (
        Icons.back_hand_rounded,
        AppGradients.rose,
        'Stiff hands',
        'Arthritis',
      ),
      BodyCondition.soreKnees => (
        Icons.airline_seat_legroom_normal_rounded,
        AppGradients.orange,
        'Sore knees',
        'Arthritis',
      ),
      BodyCondition.memory => (
        Icons.psychology_rounded,
        AppGradients.purple,
        'Memory',
        'Forgetful or dementia',
      ),
      BodyCondition.balance => (
        Icons.balance_rounded,
        AppGradients.teal,
        'Balance',
        'Worried about falls',
      ),
    };
    final selected = _conditions.contains(condition);
    return SelectCard(
      icon: icon,
      gradient: gradient,
      title: title,
      subtitle: subtitle,
      selected: selected,
      onTap: () => setState(
        () => selected
            ? _conditions.remove(condition)
            : _conditions.add(condition),
      ),
    );
  }

  List<Widget> _positionAndSafety(TextTheme text) => [
    _Title('How do you prefer to dance?'),
    if (_askForPosition && _position == null)
      Semantics(
        liveRegion: true,
        child: Text(
          'Please choose one to continue.',
          style: text.titleMedium!.copyWith(color: AppColors.rose),
        ),
      ),
    AdaptiveGrid(
      minItemWidth: 140,
      maxColumns: 2,
      children: [
        _positionCard(
          DancePosition.seated,
          Icons.chair_rounded,
          AppGradients.blue,
          'In a sturdy chair',
        ),
        _positionCard(
          DancePosition.standing,
          Icons.accessibility_new_rounded,
          AppGradients.green,
          'Near a chair',
        ),
      ],
    ),
    AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.health_and_safety_rounded,
            color: AppColors.green,
            size: 32,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'DanceMate is gentle exercise, not medical treatment. Check '
              'with your doctor first if you have had a recent fall or '
              'surgery.',
              style: text.bodyLarge,
            ),
          ),
        ],
      ),
    ),
  ];

  Widget _positionCard(
    DancePosition position,
    IconData icon,
    Gradient gradient,
    String subtitle,
  ) => SelectCard(
    icon: icon,
    gradient: gradient,
    title: position.label,
    subtitle: subtitle,
    selected: _position == position,
    oneOfMany: true,
    onTap: () => setState(() => _position = position),
  );
}

class _Title extends StatelessWidget {
  const _Title(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(text, style: Theme.of(context).textTheme.headlineLarge),
  );
}
