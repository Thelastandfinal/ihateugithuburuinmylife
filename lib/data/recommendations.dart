import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'comfort_profile.dart';

class Recommendation {
  const Recommendation(
    this.title,
    this.reason,
    this.minutes, {
    this.helps,
    this.positions = const {DancePosition.seated, DancePosition.standing},
  });

  final String title;
  final String reason;
  final int minutes;

  /// The condition this suits, or null if it suits everyone.
  final BodyCondition? helps;
  final Set<DancePosition> positions;
}

/// Sample sessions until the lesson content arrives in slice A3.
const _catalogue = [
  Recommendation(
    'Seated sway',
    'Easy on sore knees',
    8,
    helps: BodyCondition.soreKnees,
    positions: {DancePosition.seated},
  ),
  Recommendation(
    'Small-step sway',
    'Little steps for sore knees',
    8,
    helps: BodyCondition.soreKnees,
    positions: {DancePosition.standing},
  ),
  Recommendation(
    'Soft hands',
    'Gentle for stiff hands',
    10,
    helps: BodyCondition.stiffHands,
  ),
  Recommendation(
    'One step at a time',
    'The same cues every time',
    8,
    helps: BodyCondition.memory,
  ),
  Recommendation(
    'Steady in your chair',
    'Balance practice, sitting down',
    8,
    helps: BodyCondition.balance,
    positions: {DancePosition.seated},
  ),
  Recommendation(
    'Holding the chair',
    'Balance practice with support',
    10,
    helps: BodyCondition.balance,
    positions: {DancePosition.standing},
  ),
  Recommendation(
    'Arms to the music',
    'A gentle warm-up in your chair',
    6,
    positions: {DancePosition.seated},
  ),
  Recommendation(
    'Waltz warm-up',
    'A gentle start on your feet',
    6,
    positions: {DancePosition.standing},
  ),
  Recommendation('Count and clap', 'Find the 1-2-3 beat', 5),
];

/// Sessions for each of the user's conditions, topped up with general ones so
/// there are always at least two.
List<Recommendation> recommendFor(ComfortProfile profile) {
  final suitable = _catalogue.where(
    (item) => item.positions.contains(profile.position),
  );
  final matches = suitable
      .where((item) => profile.conditions.contains(item.helps))
      .toList();
  final general = suitable.where((item) => item.helps == null);
  return [...matches, ...general.take(2 - matches.length.clamp(0, 2))];
}

final recommendationsProvider = Provider<List<Recommendation>>((ref) {
  final profile = ref.watch(comfortProfileProvider);
  return profile == null ? const [] : recommendFor(profile);
});
