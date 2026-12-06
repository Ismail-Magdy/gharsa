import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/extensions/navigation_extension.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/core/widgets/custom_app_bar.dart";
import "package:gharsa/core/widgets/custom_feedback_dialog.dart";
import "package:gharsa/core/widgets/social_auth_section.dart";
import "package:gharsa/features/signup/presentation/cubit/sign_up_cubit.dart";
import "package:gharsa/features/signup/presentation/cubit/sign_up_state.dart";
import "package:gharsa/features/signup/presentation/widgets/sign_up_form.dart";

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state is SignUpSuccess) {
          showFeedbackDialog(
            context,
            icon: Icons.check_circle_outline_rounded,
            color: AppColors.success,
            title: "تم إنشاء الحساب بنجاح",
            message:
                "تم إرسال رسالة تأكيد إلى بريدك الإلكتروني، يرجى فحص بريدك الإلكتروني ثم تسجيل الدخول",
            onFinish: () {
              context.pushReplacementNamed(Routes.loginScreen);
            },
          );
        } else if (state is SignUpError) {
          showFeedbackDialog(
            context,
            icon: Icons.error_outline_rounded,
            color: AppColors.error,
            title: "فشل إنشاء الحساب",
            message: state.message,
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: const CustomAppBar(
          text: "اشتراك",
          color: AppColors.black,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: .symmetric(horizontal: 24.w, vertical: 16.h),
            child: Column(
              children: [
                const SignUpForm(),
                verticalSpace(24),
                const SocialAuthSection(),
                verticalSpace(20),
                Row(
                  mainAxisAlignment: .center,
                  textDirection: .rtl,
                  children: [
                    Text(
                      "لديك حساب ؟ ",
                      style: TextStyle(
                        fontFamily: AppFonts.cairo,
                        fontSize: 13.sp,
                        fontWeight: FontWeightHelper.medium,
                        color: AppColors.grey,
                      ),
                    ),
                    GestureDetector(
                      onTap: () =>
                          context.pushReplacementNamed(Routes.loginScreen),
                      child: Text(
                        "تسجيل دخول",
                        style: TextStyle(
                          fontFamily: AppFonts.cairo,
                          fontSize: 13.sp,
                          fontWeight: FontWeightHelper.semiBold,
                          color: AppColors.linkBlue,
                        ),
                      ),
                    ),
                  ],
                ),
                verticalSpace(16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
