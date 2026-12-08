import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:flutter_svg/flutter_svg.dart";
import "package:gharsa/core/helpers/constants/app_assets.dart";
import "package:gharsa/core/theming/app_colors.dart";

class RootBottomNavBar extends StatelessWidget {
  const RootBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
  });

  final int currentIndex;
  final ValueChanged<int> onTabSelected;

  static const List<String> _icons = [
    AppAssets.homeNavIcon,
    AppAssets.cartNavIcon,
    AppAssets.chatNavIcon,
    AppAssets.profileNavIcon,
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        margin: .symmetric(horizontal: 20.w, vertical: 12.h),
        padding: .symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: .circular(28.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.08),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: .spaceAround,
          children: List.generate(_icons.length, (index) {
            final isSelected = index == currentIndex;
            return GestureDetector(
              behavior: .opaque,
              onTap: () => onTabSelected(index),
              child: Padding(
                padding: .symmetric(horizontal: 12.w, vertical: 4.h),
                child: SvgPicture.asset(
                  _icons[index],
                  width: 24.w,
                  height: 24.h,
                  colorFilter: .mode(
                    isSelected
                        ? AppColors.primaryColor
                        : AppColors.unselectedTabGrey,
                    .srcIn,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
