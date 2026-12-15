import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum BodyCondition { stiffHands, soreKnees, memory, balance }

enum DancePosition {
  seated('Seated'),
  standing('Standing');

  const DancePosition(this.label);

  final String label;
}

/// What the user told us about their body and how they like to dance.
class ComfortProfile {
  const ComfortProfile({this.conditions = const {}, required this.position});

  /// Reads a saved profile, or returns null if [source] can't be understood,
  /// in which case the user is simply asked again.
  static ComfortProfile? tryParse(String? source) {
    if (source == null) return null;
    try {
      final json = jsonDecode(source) as Map<String, dynamic>;
      return ComfortProfile(
        conditions: {
          for (final name in json['conditions'] as List)
            BodyCondition.values.byName(name as String),
        },
        position: DancePosition.values.byName(json['position'] as String),
      );
    } on FormatException {
      return null;
    } on TypeError {
      return null;
    } on ArgumentError {
      return null;
    }
  }

  final Set<BodyCondition> conditions;
  final DancePosition position;

  String encode() => jsonEncode({
    'conditions': [for (final condition in conditions) condition.name],
    'position': position.name,
  });
}

/// Storage on the phone. Opened in `main` before the first frame.
final preferencesProvider = Provider<SharedPreferencesWithCache>(
  (ref) => throw StateError('Override preferencesProvider at startup'),
);

Future<SharedPreferencesWithCache> openPreferences() =>
    SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: {ComfortProfileNotifier.storageKey},
      ),
    );

/// The saved comfort profile, or null until onboarding is finished.
final comfortProfileProvider =
    NotifierProvider<ComfortProfileNotifier, ComfortProfile?>(
      ComfortProfileNotifier.new,
    );

class ComfortProfileNotifier extends Notifier<ComfortProfile?> {
  static const storageKey = 'comfort_profile';

  @override
  ComfortProfile? build() => ComfortProfile.tryParse(
    ref.watch(preferencesProvider).getString(storageKey),
  );

  Future<void> save(ComfortProfile profile) async {
    await ref.read(preferencesProvider).setString(storageKey, profile.encode());
    state = profile;
  }
}
