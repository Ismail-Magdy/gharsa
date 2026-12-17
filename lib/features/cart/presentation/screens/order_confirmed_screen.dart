import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/extensions/navigation_extension.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/core/widgets/custom_button.dart";

class OrderConfirmedScreen extends StatelessWidget {
  const OrderConfirmedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.white, AppColors.detailsContainerBg],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(
                      CupertinoIcons.cloud_fill,
                      size: 140.sp,
                      color: AppColors.primaryColor,
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 14.h),
                      child: Icon(
                        CupertinoIcons.checkmark_alt,
                        size: 56.sp,
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
                verticalSpace(24),
                Text(
                  "تم تأكيد الطلب بنجاح",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: AppFonts.cairo,
                    fontSize: 22.sp,
                    fontWeight: FontWeightHelper.bold,
                    color: AppColors.black,
                  ),
                ),
                verticalSpace(40),
                CustomButton(
                  text: "العودة للصفحة الرئيسية",
                  onPressed: () =>
                      context.pushNamedAndRemoveAll(Routes.rootScreen),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
