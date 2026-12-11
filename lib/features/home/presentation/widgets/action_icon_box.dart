import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/theming/app_colors.dart";

class ActionIconBox extends StatelessWidget {
  const ActionIconBox({super.key, required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44.w,
        height: 44.h,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: .circular(12.r),
          border: .all(color: AppColors.searchBorderGrey),
        ),
        child: Center(child: child),
      ),
    );
  }
}
