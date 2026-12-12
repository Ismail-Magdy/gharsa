import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/extensions/context_extension.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.text,
    this.color,
    this.backgroundColor,
    this.leadingIcon,
  });
  final String text;
  final Color? color;
  final Color? backgroundColor;
  final IconData? leadingIcon;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? AppColors.white,
      scrolledUnderElevation: 0,
      elevation: 0,
      leading: GestureDetector(
        onTap: () => context.pop(),
        child: Icon(
          leadingIcon ?? Icons.arrow_back_ios_new,
          color: color ?? AppColors.primaryColor,
        ),
      ),
      title: Text(
        text,
        style: TextStyle(
          color: color ?? AppColors.primaryColor,
          fontWeight: FontWeightHelper.bold,
          fontSize: 18.sp,
        ),
      ),
      centerTitle: true,
    );
  }
}
