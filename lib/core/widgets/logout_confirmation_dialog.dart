import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/extensions/navigation_extension.dart";
import "package:gharsa/core/helpers/shared_reference_helpers/session_helper.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/core/widgets/custom_feedback_dialog.dart";

/// Shows the unified logout confirmation dialog. On confirm: clears the
/// session, shows a feedback dialog, then resets navigation to the login screen
Future<void> showLogoutConfirmationDialog(BuildContext context) async {
  final rootContext = Navigator.of(context, rootNavigator: true).context;

  final confirmed = await showDialog<bool>(
    context: rootContext,
    builder: (_) => const _LogoutConfirmationDialog(),
  );
  if (confirmed != true) return;

  await SessionHelper.clearSession();
  if (!rootContext.mounted) return;

  showFeedbackDialog(
    rootContext,
    icon: CupertinoIcons.square_arrow_left,
    color: AppColors.primaryColor,
    title: "تم تسجيل الخروج",
    message: "تم تسجيل الخروج بنجاح",
    onFinish: () {
      if (rootContext.mounted) {
        rootContext.pushNamedAndRemoveAll(Routes.loginScreen);
      }
    },
  );
}

class _LogoutConfirmationDialog extends StatelessWidget {
  const _LogoutConfirmationDialog();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        backgroundColor: AppColors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: .circular(20.r)),
        title: Text(
          "تسجيل الخروج",
          style: TextStyle(
            fontFamily: AppFonts.cairo,
            fontSize: 18.sp,
            fontWeight: FontWeightHelper.bold,
            color: AppColors.black,
          ),
        ),
        content: Text(
          "هل أنت متأكد أنك تريد تسجيل الخروج؟",
          style: TextStyle(
            fontFamily: AppFonts.cairo,
            fontSize: 14.sp,
            fontWeight: FontWeightHelper.regular,
            color: AppColors.darkGrey,
          ),
        ),
        actionsPadding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
        actions: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(false),
            child: Text(
              "إلغاء",
              style: TextStyle(
                fontFamily: AppFonts.cairo,
                fontSize: 14.sp,
                fontWeight: FontWeightHelper.semiBold,
                color: AppColors.darkGrey,
              ),
            ),
          ),

          horizontalSpace(4),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(
              backgroundColor: AppColors.error.withValues(alpha: 0.1),
              shape: RoundedRectangleBorder(borderRadius: .circular(12.r)),
              padding: .symmetric(horizontal: 16.w),
            ),
            child: Text(
              "تسجيل الخروج",
              style: TextStyle(
                fontFamily: AppFonts.cairo,
                fontSize: 14.sp,
                fontWeight: FontWeightHelper.bold,
                color: AppColors.error,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
