import 'package:material_ui/material_ui.dart';

/// Tells the user that [feature] is not built yet, so no button feels broken.
void showComingSoon(BuildContext context, String feature) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text('Coming soon: $feature')));
}
