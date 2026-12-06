import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:flutter_svg/flutter_svg.dart";
import "package:gharsa/core/helpers/constants/app_assets.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/core/widgets/auth_divider.dart";
import "package:gharsa/core/widgets/custom_feedback_dialog.dart";

class SocialAuthButton extends StatelessWidget {
  const SocialAuthButton({
    super.key,
    required this.text,
    required this.iconPath,
    required this.onPressed,
  });

  final String text;
  final String iconPath;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: .infinity,
      height: 48.h,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.white,
          side: BorderSide(
            color: AppColors.grey.withValues(alpha: 0.25),
            width: 1,
          ),
          shape: RoundedRectangleBorder(borderRadius: .circular(12.r)),
        ),
        child: Row(
          mainAxisAlignment: .center,
          textDirection: .rtl,
          children: [
            Text(
              text,
              style: TextStyle(
                fontFamily: AppFonts.cairo,
                fontSize: 15.sp,
                fontWeight: FontWeightHelper.medium,
                color: AppColors.black,
              ),
            ),
            horizontalSpace(10),
            SvgPicture.asset(iconPath, width: 22.w, height: 22.h),
          ],
        ),
      ),
    );
  }
}

class SocialAuthSection extends StatelessWidget {
  const SocialAuthSection({super.key});

  void _showSocialUnavailableFeedback(BuildContext context) {
    showFeedbackDialog(
      context,
      icon: Icons.warning_amber_rounded,
      color: AppColors.warning,
      title: "غير متاح حالياً",
      message: "تسجيل الدخول عبر وسائل التواصل الاجتماعي غير متاح حالياً",
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: .min,
      children: [
        const AuthDivider(),
        verticalSpace(24),
        SocialAuthButton(
          text: "تسجيل الدخول بإستخدام جوجل",
          iconPath: AppAssets.googleIcon,
          onPressed: () => _showSocialUnavailableFeedback(context),
        ),
        verticalSpace(14),
        SocialAuthButton(
          text: "تسجيل الدخول بإستخدام فيس بوك",
          iconPath: AppAssets.facebookIcon,
          onPressed: () => _showSocialUnavailableFeedback(context),
        ),
      ],
    );
  }
}
