import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/constants/app_assets.dart";
import "package:gharsa/features/splash/presentation/widgets/animated_splash_flower.dart";

class SplashFlowersLayer extends StatelessWidget {
  const SplashFlowersLayer({super.key, required this.controller});

  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    final fadeAnimation = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.15, 0.65, curve: Curves.easeOut),
    );

    final flowers = <_FlowerConfig>[
      //
      _FlowerConfig(
        assetPath: AppAssets.splashFlower1,
        width: 94.w,
        height: 81.h,
        top: 0,
        left: 0,
        right: 0,
        beginOffset: const Offset(0, -1.5),
        intervalBegin: 0.12,
        intervalEnd: 0.68,
        centerHorizontally: true,
      ),
      //
      _FlowerConfig(
        assetPath: AppAssets.splashFlower2,
        width: 62.w,
        height: 62.h,
        top: 112.h,
        left: 16.w,
        beginOffset: const Offset(-1.8, 0),
        intervalBegin: 0.16,
        intervalEnd: 0.72,
      ),
      //
      _FlowerConfig(
        assetPath: AppAssets.splashFlower3,
        width: 59.w,
        height: 118.h,
        top: 150.h,
        right: 0,
        beginOffset: const Offset(1.8, 0),
        intervalBegin: 0.16,
        intervalEnd: 0.72,
      ),
      //
      _FlowerConfig(
        assetPath: AppAssets.splashFlower4,
        width: 94.w,
        height: 94.h,
        top: 255.h,
        left: 132.w,
        beginOffset: const Offset(0, -3.5),
        intervalBegin: 0.20,
        intervalEnd: 0.76,
      ),
      //
      _FlowerConfig(
        assetPath: AppAssets.splashFlower6,
        width: 52.w,
        height: 99.h,
        top: 495.h,
        left: 0,
        beginOffset: const Offset(-1.8, 0),
        intervalBegin: 0.18,
        intervalEnd: 0.74,
      ),
      //
      _FlowerConfig(
        assetPath: AppAssets.splashFlower5,
        width: 94.w,
        height: 94.h,
        top: 488.h,
        right: 40.w,
        beginOffset: const Offset(1.8, 0),
        intervalBegin: 0.20,
        intervalEnd: 0.76,
      ),
      //
      _FlowerConfig(
        assetPath: AppAssets.splashFlower7,
        width: 62.w,
        height: 62.h,
        bottom: 185.h,
        right: 85.w,
        beginOffset: const Offset(2.5, 0),
        intervalBegin: 0.22,
        intervalEnd: 0.78,
      ),
      //
      _FlowerConfig(
        assetPath: AppAssets.splashFlower8,
        width: 106.w,
        height: 106.h,
        bottom: 92.h,
        left: 52.w,
        beginOffset: const Offset(0, 2.0),
        intervalBegin: 0.18,
        intervalEnd: 0.74,
      ),
      //
      _FlowerConfig(
        assetPath: AppAssets.splashFlower9,
        width: 80.w,
        height: 69.h,
        bottom: 0,
        right: 0,
        beginOffset: const Offset(0, 1.8),
        intervalBegin: 0.14,
        intervalEnd: 0.70,
      ),
      //
    ];

    return Stack(
      children: [
        for (final flower in flowers)
          _buildPositionedFlower(flower, fadeAnimation),
      ],
    );
  }

  Widget _buildPositionedFlower(
    _FlowerConfig flower,
    Animation<double> fadeAnimation,
  ) {
    final slideAnimation =
        Tween<Offset>(begin: flower.beginOffset, end: Offset.zero).animate(
          CurvedAnimation(
            parent: controller,
            curve: Interval(
              flower.intervalBegin,
              flower.intervalEnd,
              curve: Curves.easeOutCubic,
            ),
          ),
        );

    final widget = AnimatedSplashFlower(
      assetPath: flower.assetPath,
      width: flower.width,
      height: flower.height,
      slideAnimation: slideAnimation,
      fadeAnimation: fadeAnimation,
    );

    return Positioned(
      top: flower.top,
      bottom: flower.bottom,
      left: flower.left,
      right: flower.right,
      child: flower.centerHorizontally ? Center(child: widget) : widget,
    );
  }
}

class _FlowerConfig {
  const _FlowerConfig({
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
