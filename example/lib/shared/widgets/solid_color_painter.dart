import 'package:flutter/widgets.dart';

/// A custom painter that fills the entire area with a solid color.
///
/// This [SolidColorPainter] can be used to paint a background with a single color.
/// It is useful when you want a uniform background without any patterns.
class SolidColorPainter extends CustomPainter {
  /// Creates a new [SolidColorPainter] with the given [color].
  const SolidColorPainter({required this.color});

  /// The color used to fill the entire area.
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
