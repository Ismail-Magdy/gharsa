import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/widgets/custom_button.dart";

/// Shown when the internet connection is lost.
class OfflineModeWidget extends StatelessWidget {
  const OfflineModeWidget({super.key, this.onRetry, this.isChecking = false});

  final VoidCallback? onRetry;
  final bool isChecking;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: .symmetric(horizontal: 32.w),
            child: Column(
              mainAxisAlignment: .center,
              crossAxisAlignment: .center,
              children: [
                Icon(
                  Icons.wifi_off_rounded,
                  size: 100.sp,
                  color: AppColors.primaryColor,
                ),
                //
                verticalSpace(30),
                //
                Text(
                  "لا يوجد اتصال بالإنترنت",
                  textAlign: .center,
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: .bold,
                    color: Colors.black,
                  ),
                ),
                //
                verticalSpace(12),
                //
                Text(
                  "يبدو أنك غير متصل بالشبكة.\nيرجى التحقق من اتصالك والمحاولة مرة أخرى",
                  textAlign: .center,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: .w500,
                    color: Colors.grey[600],
                    height: 1.5.h,
                  ),
                ),
                if (onRetry != null) ...[
                  verticalSpace(28),
                  if (isChecking)
                    const CupertinoActivityIndicator()
                  else
                    CustomButton(text: "إعادة المحاولة", onPressed: onRetry),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
