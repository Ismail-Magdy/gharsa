import "package:flutter/widgets.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";

class AboutSection extends StatelessWidget {
  const AboutSection({super.key, required this.heading, required this.body});

  final String heading;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          heading,
          style: TextStyle(
            fontFamily: AppFonts.cairo,
            fontSize: 20.sp,
            fontWeight: FontWeightHelper.bold,
            color: AppColors.primaryColor,
          ),
        ),
        verticalSpace(6),
        Text(
          body,
          style: TextStyle(
            fontFamily: AppFonts.cairo,
            fontSize: 14.sp,
            height: 1.7,
            color: AppColors.darkGrey,
          ),
        ),
      ],
    );
  }
}
