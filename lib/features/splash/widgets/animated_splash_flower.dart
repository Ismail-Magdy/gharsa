import "package:flutter/material.dart";
import "package:flutter_svg/flutter_svg.dart";

class AnimatedSplashFlower extends StatelessWidget {
  const AnimatedSplashFlower({
    super.key,
    required this.assetPath,
    required this.width,
    required this.height,
    required this.slideAnimation,
    required this.fadeAnimation,
  });

  final String assetPath;
  final double width;
  final double height;
  final Animation<Offset> slideAnimation;
  final Animation<double> fadeAnimation;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnimation,
      child: SlideTransition(
        position: slideAnimation,
        child: SvgPicture.asset(
          assetPath,
          width: width,
          height: height,
          fit: .contain,
        ),
      ),
    );
  }
}
