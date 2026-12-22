import "package:flutter/widgets.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";

class BulletText extends StatelessWidget {
  const BulletText(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .only(bottom: 6.h),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: AppFonts.cairo,
          fontSize: 14.sp,
          height: 1.6,
          color: AppColors.darkGrey,
        ),
      ),
    );
  }
}
