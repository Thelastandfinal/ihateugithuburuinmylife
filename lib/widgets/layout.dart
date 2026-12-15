import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'match_height.dart';

/// A scrolling tab page with standard margins that clears the bottom bar.
class ScreenList extends StatelessWidget {
  const ScreenList({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final insets = MediaQuery.paddingOf(context);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSizes.pagePadding,
        insets.top + 16,
        AppSizes.pagePadding,
        insets.bottom + 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSizes.gap,
        children: children,
      ),
    );
  }
}

/// A heading for a group of cards inside a screen.
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Semantics(
        header: true,
        child: Text(title, style: Theme.of(context).textTheme.headlineSmall),
      ),
    );
  }
}

/// Lays children out in equal columns, dropping to fewer columns when the
/// phone's text size leaves each one too narrow to read.
class AdaptiveGrid extends StatelessWidget {
  const AdaptiveGrid({
    super.key,
    required this.minItemWidth,
    required this.maxColumns,
    required this.children,
  });

  /// Width one item needs at normal text size.
  final double minItemWidth;
  final int maxColumns;
  final List<Widget> children;

  static const _spacing = 12.0;

  @override
  Widget build(BuildContext context) {
    final needed = MediaQuery.textScalerOf(context).scale(minItemWidth);
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns =
            ((constraints.maxWidth + _spacing) / (needed + _spacing))
                .floor()
                .clamp(1, maxColumns);
        return Column(
          spacing: _spacing,
          children: [
            for (var start = 0; start < children.length; start += columns)
              MatchHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: _spacing,
                  children: [
                    for (var i = start; i < start + columns; i++)
                      Expanded(
                        child: i < children.length
                            ? children[i]
                            : const SizedBox.shrink(),
                      ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
