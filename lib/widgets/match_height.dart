import 'package:material_ui/material_ui.dart';

/// [IntrinsicHeight] that measures again when a font finishes loading.
///
/// Fonts download after the first frame. Flutter then lays text out in the new
/// font but keeps the height it measured with the old one, so text that now
/// wraps onto another line overflows. Rebuilding [child] clears that old
/// measurement. Any state inside [child] is lost when this happens.
class MatchHeight extends StatefulWidget {
  const MatchHeight({super.key, required this.child});

  final Widget child;

  @override
  State<MatchHeight> createState() => _MatchHeightState();
}

class _MatchHeightState extends State<MatchHeight> {
  int _fontChanges = 0;

  @override
  void initState() {
    super.initState();
    PaintingBinding.instance.systemFonts.addListener(_onFontsChanged);
  }

  @override
  void dispose() {
    PaintingBinding.instance.systemFonts.removeListener(_onFontsChanged);
    super.dispose();
  }

  void _onFontsChanged() => setState(() => _fontChanges++);

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: KeyedSubtree(key: ValueKey(_fontChanges), child: widget.child),
    );
  }
}
