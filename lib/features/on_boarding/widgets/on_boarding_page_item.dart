import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/features/on_boarding/widgets/on_boarding_page_model.dart";

class OnBoardingPageItem extends StatelessWidget {
  const OnBoardingPageItem({super.key, required this.page});

  final OnBoardingPageModel page;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: .expand,
      children: [
        // Upper Background Image
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          bottom: 250.h,
          child: Image.asset(page.imagePath, fit: .cover),
        ),

        // Smooth Gradient Fade Into Dark Forest Green
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: 360.h,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: .topCenter,
                end: .bottomCenter,
                stops: const [0.0, 0.32, 0.55, 1.0],
                colors: [
                  AppColors.darkForestGreen.withValues(alpha: 0.0),
                  AppColors.darkForestGreen.withValues(alpha: 0.78),
                  AppColors.darkForestGreen,
                  AppColors.darkForestGreen,
                ],
              ),
            ),
          ),
        ),

        // Headline & Optional Subtitle
        Positioned(
          left: 24.w,
          right: 24.w,
          bottom: 165.h,
          child: Column(
            mainAxisSize: .min,
            children: [
              Text(
                page.title,
                textAlign: .center,
                textDirection: .rtl,
                style: TextStyle(
                  fontFamily: AppFonts.cairo,
                  fontSize: 23.sp,
                  fontWeight: FontWeightHelper.bold,
                  color: AppColors.white,
                  height: 1.5,
                ),
              ),
              if (page.subtitle != null) ...[
                verticalSpace(8),
                Text(
                  page.subtitle!,
                  textAlign: .center,
                  textDirection: .rtl,
                  style: TextStyle(
                    fontFamily: AppFonts.cairo,
                    fontSize: 13.sp,
                    fontWeight: FontWeightHelper.regular,
                    color: AppColors.white.withValues(alpha: 0.85),
                    height: 1.4,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
