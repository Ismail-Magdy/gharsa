import "dart:ui";

class FlowerConfig {
  const FlowerConfig({
    required this.assetPath,
    required this.width,
    required this.height,
    required this.beginOffset,
    required this.intervalBegin,
    required this.intervalEnd,
    this.top,
    this.bottom,
    this.left,
    this.right,
    this.centerHorizontally = false,
  });

  final String assetPath;
  final double width;
  final double height;
  final Offset beginOffset;
  final double intervalBegin;
  final double intervalEnd;
  final double? top;
  final double? bottom;
  final double? left;
  final double? right;
  final bool centerHorizontally;
}
