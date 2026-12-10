import 'package:flutter/widgets.dart';
import 'package:prism_ui/liquid_glass.dart';
import 'package:prism_ui/shape.dart';

/// [child] as a lens over it shows it: cut to the lens, and bent by a pane of
/// its own where [warp] gives that pane's style. It is drawn offscreen for the
/// pane, which then reads it alone and not what the lens stands on.
class LensContent extends StatelessWidget {
  const LensContent({
    super.key,
    required this.rect,
    required this.textDirection,
    required this.warp,
    required this.child,
  });

  /// The lens in the box this fills, from the start edge of [textDirection].
  final Rect rect;
  final TextDirection textDirection;
  final LiquidGlassStyle? warp;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final clipper = _LensClip(rect, textDirection);
    final warp = this.warp;
    if (warp == null) {
      return ClipPath(clipper: clipper, child: child);
    }
    return ClipPath(
      clipper: clipper,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(child: child),
          Positioned.directional(
            textDirection: textDirection,
            start: rect.left,
            top: rect.top,
            width: rect.width,
            height: rect.height,
            child: LiquidGlass(style: warp),
          ),
        ],
      ),
    );
  }
}

class _LensClip extends CustomClipper<Path> {
  const _LensClip(this.rect, this.textDirection);

  final Rect rect;
  final TextDirection textDirection;

  @override
  Path getClip(Size size) => AppShape.full.getOuterPath(
    textDirection == TextDirection.ltr
        ? rect
        : Rect.fromLTRB(
            size.width - rect.right,
            rect.top,
            size.width - rect.left,
            rect.bottom,
          ),
  );

  @override
  bool shouldReclip(_LensClip oldClipper) =>
      rect != oldClipper.rect || textDirection != oldClipper.textDirection;
}
