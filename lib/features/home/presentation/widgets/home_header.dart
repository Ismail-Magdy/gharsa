import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:flutter_svg/flutter_svg.dart";
import "package:gharsa/core/helpers/constants/app_assets.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, this.onProfileTap});

  final VoidCallback? onProfileTap;

  String _formattedToday() {
    const weekdays = [
      "الإثنين",
      "الثلاثاء",
      "الأربعاء",
      "الخميس",
      "الجمعة",
      "السبت",
      "الأحد",
    ];
    const months = [
      "يناير",
      "فبراير",
      "مارس",
      "أبريل",
      "مايو",
      "يونيو",
      "يوليو",
      "أغسطس",
      "سبتمبر",
      "أكتوبر",
      "نوفمبر",
      "ديسمبر",
    ];
    final now = DateTime.now();
    return "${weekdays[now.weekday - 1]} ${now.day} ${months[now.month - 1]}";
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Row(
          children: [
            SvgPicture.asset(AppAssets.cloudIcon, width: 26.w, height: 26.h),
            horizontalSpace(10),
            Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  "صباح الخير",
                  style: TextStyle(
                    fontFamily: AppFonts.cairo,
                    fontSize: 16.sp,
                    fontWeight: FontWeightHelper.bold,
                    color: AppColors.black,
                  ),
                ),
                Text(
                  _formattedToday(),
                  style: TextStyle(
                    fontFamily: AppFonts.cairo,
                    fontSize: 12.sp,
                    fontWeight: FontWeightHelper.regular,
                    color: AppColors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
        GestureDetector(
          onTap: onProfileTap,
          child: Container(
            width: 40.w,
            height: 40.h,
            decoration: const BoxDecoration(
              color: AppColors.primaryColor,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.person, color: AppColors.white, size: 24.sp),
          ),
        ),
      ],
    );
  }
}
