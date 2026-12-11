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
      width: .infinity,
      decoration: BoxDecoration(
        color: AppColors.promoBannerLightBg,
        borderRadius: .circular(16.r),
      ),
      clipBehavior: .antiAlias,
      child: Column(
        children: [
          Container(
            height: 80.h,
            width: .infinity,
            padding: .symmetric(horizontal: 16.w),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.promoBannerLightBg,
                  AppColors.splashGradientBottom,
                ],
                begin: .topRight,
                end: .bottomLeft,
              ),
            ),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Icon(
                  Icons.eco_outlined,
                  color: AppColors.primaryColor.withValues(alpha: 0.35),
                  size: 45.sp,
                ),
                Icon(
                  Icons.local_florist_outlined,
                  color: AppColors.primaryColor.withValues(alpha: 0.3),
                  size: 45.sp,
                ),
              ],
            ),
          ),
          Container(
            width: .infinity,
            padding: .symmetric(horizontal: 18.w, vertical: 14.h),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: .vertical(
                top: .circular(10.r),
                bottom: .circular(16.r),
              ),
            ),
            child: Column(
              crossAxisAlignment: .start,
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
                  padding: .symmetric(horizontal: 12.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppColors.promoBadgeYellow,
                    borderRadius: .circular(8.r),
                  ),
                  child: Text(
                    "عشرون جنيها",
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
