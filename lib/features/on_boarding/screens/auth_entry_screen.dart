import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/constants/app_assets.dart";
import "package:gharsa/core/helpers/extensions/navigation_extension.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/widgets/custom_button.dart";
import "package:gharsa/features/on_boarding/widgets/auth_entry_divider.dart";
import "package:gharsa/features/on_boarding/widgets/social_auth_button.dart";

class AuthEntryScreen extends StatelessWidget {
  const AuthEntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: .symmetric(horizontal: 24.w),
          child: Column(
            children: [
              verticalSpace(80),
              Image.asset(
                AppAssets.splashLogo,
                width: 500.w,
                height: 140.h,
                fit: .cover,
              ),
              verticalSpace(120),
              CustomButton(
                text: "تسجيل دخول",
                onPressed: () => context.pushNamed(Routes.loginScreen),
                height: 48.h,
                borderRadius: 12.r,
              ),
              verticalSpace(20),
              CustomButton(
                text: "اشتراك",
                onPressed: () => context.pushNamed(Routes.signupScreen),
                color: AppColors.white,
                textColor: AppColors.primaryColor,
                borderColor: AppColors.primaryColor,
                height: 48.h,
                borderRadius: 12.r,
              ),
              verticalSpace(40),
              const AuthEntryDivider(),
              verticalSpace(40),
              SocialAuthButton(
                text: "تسجيل الدخول بإستخدام جوجل",
                iconPath: AppAssets.googleIcon,
                onPressed: () {},
              ),
              verticalSpace(20),
              SocialAuthButton(
                text: "تسجيل الدخول بإستخدام فيس بوك",
                iconPath: AppAssets.facebookIcon,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
