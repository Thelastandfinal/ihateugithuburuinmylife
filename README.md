# DanceMate

Gentle waltz lessons for seniors, built with Flutter for iOS and Android.
The roadmap is in [docs/plan.md](docs/plan.md).

## Run

```sh
flutter pub get
flutter run
```

## Check your work

```sh
dart format lib test
flutter analyze
flutter test
```

CI runs the same checks on every push, then builds the Android and iOS apps.

## Where things live

| Folder | What is in it |
| --- | --- |
| `lib/features/` | One folder per tab (home, learn, dance, together, me), plus onboarding |
| `lib/widgets/` | Shared design system: buttons, cards, chips, stats, progress ring, stars |
| `lib/theme/` | Colours, gradients, sizes and text styles |
| `lib/data/sample_data.dart` | The made-up data every screen shows during Alpha |
| `lib/data/comfort_profile.dart` | The onboarding answers, saved on the phone |
| `lib/router.dart` | The five tabs, onboarding and their routes |
