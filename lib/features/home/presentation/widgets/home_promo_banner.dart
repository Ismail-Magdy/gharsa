import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";

class HomePromoBanner extends StatelessWidget {
  const HomePromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.promoBannerLightBg,
        borderRadius: BorderRadius.circular(16.r),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            height: 54.h,
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.promoBannerLightBg,
                  AppColors.splashGradientBottom,
                ],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  Icons.eco_outlined,
                  color: AppColors.primaryColor.withValues(alpha: 0.35),
                  size: 38.sp,
                ),
                Icon(
                  Icons.local_florist_outlined,
                  color: AppColors.primaryColor.withValues(alpha: 0.3),
                  size: 34.sp,
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(16.r)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "توصيل مجاني",
                  style: TextStyle(
                    fontFamily: AppFonts.cairo,
                    fontSize: 16.sp,
                    fontWeight: FontWeightHelper.bold,
                    color: AppColors.white,
                  ),
                ),
                verticalSpace(6),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.promoBadgeYellow,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    "From 20 EGP",
                    style: TextStyle(
                      fontFamily: AppFonts.cairo,
                      fontSize: 11.sp,
                      fontWeight: FontWeightHelper.bold,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
