import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:flutter_svg/flutter_svg.dart";
import "package:gharsa/core/helpers/constants/app_assets.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({
    super.key,
    this.onSearchTap,
    this.onFilterTap,
    this.onNotificationTap,
  });

  final VoidCallback? onSearchTap;
  final VoidCallback? onFilterTap;
  final VoidCallback? onNotificationTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _ActionIconBox(
          onTap: onNotificationTap,
          child: Icon(
            Icons.notifications_none_rounded,
            color: AppColors.darkGrey,
            size: 22.sp,
          ),
        ),
        horizontalSpace(10),
        Expanded(
          child: GestureDetector(
            onTap: onSearchTap,
            child: Container(
              height: 44.h,
              padding: EdgeInsets.symmetric(horizontal: 14.w),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppColors.searchBorderGrey),
              ),
              child: Row(
                children: [
                  Icon(Icons.search, color: AppColors.grey, size: 20.sp),
                  horizontalSpace(8),
                  Text(
                    "بحث",
                    style: TextStyle(
                      fontFamily: AppFonts.cairo,
                      fontSize: 13.sp,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        horizontalSpace(10),
        _ActionIconBox(
          onTap: onFilterTap,
          child: SvgPicture.asset(
            AppAssets.filterIcon,
            width: 20.w,
            height: 20.w,
          ),
        ),
      ],
    );
  }
}

class _ActionIconBox extends StatelessWidget {
  const _ActionIconBox({required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44.h,
        height: 44.h,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.searchBorderGrey),
        ),
        child: Center(child: child),
      ),
    );
  }
}
