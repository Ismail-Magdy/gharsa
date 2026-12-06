import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";

class AuthEntryDivider extends StatelessWidget {
  const AuthEntryDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final dividerColor = AppColors.grey.withValues(alpha: 0.35);

    return Row(
      children: [
        Expanded(child: Divider(color: dividerColor, thickness: 1)),
        horizontalSpace(12),
        Text(
          "أو",
          style: TextStyle(
            fontFamily: AppFonts.cairo,
            fontSize: 14.sp,
            fontWeight: FontWeightHelper.medium,
            color: AppColors.grey,
          ),
        ),
        horizontalSpace(12),
        Expanded(child: Divider(color: dividerColor, thickness: 1)),
      ],
    );
  }
}
