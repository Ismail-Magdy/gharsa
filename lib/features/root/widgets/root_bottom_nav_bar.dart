import "dart:ui";

import "package:flutter/cupertino.dart";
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
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28.r),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(28.r),
                border: Border.all(
                  color: AppColors.white.withValues(alpha: 0.85),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black.withValues(alpha: 0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(_icons.length, (index) {
                  final isSelected = index == currentIndex;
                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onTabSelected(index),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 4.h,
                      ),
                      child: index == 2
                          ? Icon(
                              isSelected
                                  ? CupertinoIcons.heart_fill
                                  : CupertinoIcons.heart,
                              size: 24.sp,
                              color: isSelected
                                  ? AppColors.primaryColor
                                  : AppColors.unselectedTabGrey,
                            )
                          : SvgPicture.asset(
                              _icons[index],
                              width: 24.w,
                              height: 24.h,
                              colorFilter: ColorFilter.mode(
                                isSelected
                                    ? AppColors.primaryColor
                                    : AppColors.unselectedTabGrey,
                                BlendMode.srcIn,
                              ),
                            ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
