import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/core/widgets/custom_app_bar.dart";

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        text: "الإشعارات",
        color: AppColors.black,
        leadingIcon: CupertinoIcons.chevron_forward,
      ),
      body: Center(
        child: Padding(
          padding: .symmetric(horizontal: 24.w),
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Container(
                width: 88.w,
                height: 88.w,
                decoration: const BoxDecoration(
                  color: AppColors.productCardBg,
                  shape: .circle,
                ),
                child: Icon(
                  CupertinoIcons.bell_slash,
                  size: 42.sp,
                  color: AppColors.primaryColor,
                ),
              ),
              verticalSpace(20),
              Text(
                "لا توجد إشعارات حالياً",
                textAlign: .center,
                style: TextStyle(
                  fontFamily: AppFonts.cairo,
                  fontSize: 16.sp,
                  fontWeight: FontWeightHelper.bold,
                  color: AppColors.darkGrey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
