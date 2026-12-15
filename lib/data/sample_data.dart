import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Everything the Alpha screens show before real data exists.
///
/// Later slices replace pieces of this with real sources. Screens read it only
/// through [sampleDataProvider], so each piece can be swapped in one place.
final sampleDataProvider = Provider<SampleData>((ref) => const SampleData());

enum LessonStatus { done, current, locked }

enum DayStatus { danced, rested, upcoming }

class Lesson {
  const Lesson(
    this.number,
    this.title,
    this.subtitle,
    this.status, {
    this.stars = 0,
  });

  final int number;
  final String title;
  final String subtitle;
  final LessonStatus status;
  final int stars;
}

class Recommendation {
  const Recommendation(this.title, this.reason, this.minutes);

  final String title;
  final String reason;
  final int minutes;
}

class DancePartner {
  const DancePartner(this.name, this.age, this.lesson, this.distance);

  final String name;
  final int age;
  final int lesson;
  final String distance;
}

class SampleData {
  const SampleData();

  // Profile
  String get name => 'Margaret';
  String get dancingSince => 'Sept 2026';
  int get streakDays => 12;

  // Home
  String get todayTitle => 'The full box, slow and steady';
  int get todayMinutes => 12;
  String get todaySong => 'Blue Danube';
  String get mateSays => 'Your steps were 20% steadier this week. Lovely work.';
  int get minutesThisWeek => 46;
  int get daysDanced => 4;
  int get daysGoal => 5;
  int get stepScore => 88;
  List<Recommendation> get madeForYou => const [
    Recommendation('Seated sway', 'Easy on sore knees', 8),
    Recommendation('Soft hands', 'Gentle for stiff hands', 10),
  ];

  // Learn
  String get levelTitle => 'The box step';
  String get levelPace => 'About 2 weeks at 4 days a week';
  String get currentLessonLength => '3:20';
  double get currentLessonProgress => 0.35;
  List<Lesson> get lessons => const [
    Lesson(1, 'Feel the 1-2-3', 'Sway to the beat', .done, stars: 3),
    Lesson(2, 'Forward half-box', 'Left foot leads', .done, stars: 2),
    Lesson(3, 'Back half-box', 'Right foot leads', .done, stars: 3),
    Lesson(4, 'The full box', 'Both halves together', .current),
    Lesson(5, 'Turning box', 'A quarter turn each box', .locked),
    Lesson(6, 'Dance frame', 'Arms soft and lifted', .locked),
    Lesson(7, 'Box with a partner', 'Lead and follow', .locked),
    Lesson(8, 'Your first waltz', 'One whole song', .locked),
  ];
  int get lessonsDone =>
      lessons.where((l) => l.status == LessonStatus.done).length;

  // Dance
  String get sessionTime => '04:12';
  int get currentCount => 2;
  String get teacher => 'Rosa';
  String get danceTip =>
      'Lift your right elbow, as if resting it on a partner.';
  int get currentBox => 5;
  int get totalBoxes => 8;

  // Together
  String get teaDanceTitle => 'Thursday Tea Dance';
  String get teaDanceDetail => 'Hosted by Rosa · Box step review';
  int get teaDancePeople => 23;
  List<DancePartner> get partners => const [
    DancePartner('Walter', 81, 5, '0.8 mi'),
    DancePartner('Asha', 74, 3, '1.2 mi'),
  ];
  String get circleNews => 'Henry finished Level 1';
  String get circleNewsTime => '2 hours ago';

  // Me
  String get monthlyTime => '3h 40m';
  List<(String, DayStatus)> get week => const [
    ('Mon', .danced),
    ('Tue', .danced),
    ('Wed', .rested),
    ('Thu', .danced),
    ('Fri', .danced),
    ('Sat', .upcoming),
    ('Sun', .upcoming),
  ];
  String get sharedWith => 'Shared with Emily and Dr. Ruiz';
  String get sharedDetail => 'Weekly summary every Sunday';
}
