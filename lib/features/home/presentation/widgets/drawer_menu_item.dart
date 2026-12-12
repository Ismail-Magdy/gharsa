import "package:flutter/material.dart";
import "package:flutter/widgets.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";

class DrawerMenuItem extends StatelessWidget {
  const DrawerMenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.iconColor,
    this.textColor,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: .symmetric(horizontal: 4.w, vertical: 2.h),
      shape: RoundedRectangleBorder(borderRadius: .circular(12.r)),
      leading: Icon(
        icon,
        color: iconColor ?? AppColors.primaryColor,
        size: 22.sp,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontFamily: AppFonts.cairo,
          fontSize: 14.sp,
          fontWeight: FontWeightHelper.medium,
          color: textColor ?? AppColors.black,
        ),
      ),
    );
  }
}
