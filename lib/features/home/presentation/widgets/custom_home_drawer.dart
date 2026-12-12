import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/extensions/navigation_extension.dart";
import "package:gharsa/core/helpers/shared_reference_helpers/session_helper.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/core/widgets/custom_feedback_dialog.dart";
import "package:gharsa/core/widgets/profile_avatar.dart";
import "package:gharsa/features/root/cubit/root_cubit.dart";
import "package:url_launcher/url_launcher.dart";

class CustomHomeDrawer extends StatelessWidget {
  const CustomHomeDrawer({super.key});

  Future<void> _launchContactUri(
    BuildContext context, {
    required Uri uri,
    required String errorMessage,
  }) async {
    try {
      final launched = await launchUrl(uri, mode: .externalApplication);
      if (!launched && context.mounted) {
        showFeedbackDialog(
          context,
          icon: CupertinoIcons.exclamationmark_circle,
          color: AppColors.error,
          title: "تعذر الفتح",
          message: errorMessage,
        );
      }
    } on Object {
      if (!context.mounted) return;
      showFeedbackDialog(
        context,
        icon: CupertinoIcons.exclamationmark_circle,
        color: AppColors.error,
        title: "تعذر الفتح",
        message: errorMessage,
      );
    }
  }

  void _showContactUsSheet(BuildContext rootContext) {
    showModalBottomSheet<void>(
      context: rootContext,
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: .vertical(top: .circular(24.r)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: .symmetric(horizontal: 20.w, vertical: 20.h),
            child: Column(
              mainAxisSize: .min,
              children: [
                Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: AppColors.searchBorderGrey,
                    borderRadius: .circular(4.r),
                  ),
                ),
                verticalSpace(16),
                Text(
                  "تواصل معنا",
                  style: TextStyle(
                    fontFamily: AppFonts.cairo,
                    fontSize: 17.sp,
                    fontWeight: FontWeightHelper.bold,
                    color: AppColors.black,
                  ),
                ),
                verticalSpace(18),
                _ContactOptionTile(
                  icon: CupertinoIcons.chat_bubble_2_fill,
                  title: "واتساب",
                  subtitle: "+201206607906",
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    _launchContactUri(
                      rootContext,
                      uri: Uri.parse("https://wa.me/201206607906"),
                      errorMessage: "تعذر فتح تطبيق واتساب",
                    );
                  },
                ),
                verticalSpace(12),
                _ContactOptionTile(
                  icon: CupertinoIcons.mail_solid,
                  title: "البريد الإلكتروني",
                  subtitle: "ismailmagdy920@gmail.com",
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    _launchContactUri(
                      rootContext,
                      uri: Uri.parse("mailto:ismailmagdy920@gmail.com"),
                      errorMessage: "تعذر فتح تطبيق البريد الإلكتروني",
                    );
                  },
                ),
                verticalSpace(8),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayName = SessionHelper.displayName.trim().isNotEmpty
        ? SessionHelper.displayName
        : "مستخدم غرسة";
    final email = SessionHelper.email.trim();

    return Drawer(
      backgroundColor: AppColors.white,
      width: 280.w,
      shape: RoundedRectangleBorder(
        borderRadius: .horizontal(end: .circular(24.r)),
      ),
      child: SafeArea(
        child: Padding(
          padding: .symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Row(
                children: [
                  ProfileAvatar(radius: 26.r),
                  horizontalSpace(12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          displayName,
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: TextStyle(
                            fontFamily: AppFonts.cairo,
                            fontSize: 15.sp,
                            fontWeight: FontWeightHelper.bold,
                            color: AppColors.black,
                          ),
                        ),
                        if (email.isNotEmpty) ...[
                          verticalSpace(2),
                          Text(
                            email,
                            maxLines: 1,
                            overflow: .ellipsis,
                            style: TextStyle(
                              fontFamily: AppFonts.cairo,
                              fontSize: 12.sp,
                              fontWeight: FontWeightHelper.regular,
                              color: AppColors.grey,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              verticalSpace(24),
              Divider(color: AppColors.lightGrey, height: 1.h),
              verticalSpace(16),
              _DrawerMenuItem(
                icon: CupertinoIcons.person,
                title: "الحساب الخاص بي",
                onTap: () {
                  context.pop();
                  context.read<RootCubit>().changeTab(3);
                },
              ),
              _DrawerMenuItem(
                icon: CupertinoIcons.square_grid_2x2,
                title: "الأقسام",
                onTap: () {
                  final rootContext = Navigator.of(
                    context,
                    rootNavigator: true,
                  ).context;
                  context.pop();
                  rootContext.pushNamed(Routes.allCategoriesScreen);
                },
              ),
              _DrawerMenuItem(
                icon: CupertinoIcons.bell,
                title: "الإشعارات",
                onTap: () {
                  final rootContext = Navigator.of(
                    context,
                    rootNavigator: true,
                  ).context;
                  context.pop();
                  rootContext.pushNamed(Routes.notificationsScreen);
                },
              ),
              _DrawerMenuItem(
                icon: CupertinoIcons.phone,
                title: "تواصل معنا",
                onTap: () {
                  final rootContext = Navigator.of(
                    context,
                    rootNavigator: true,
                  ).context;
                  context.pop();
                  _showContactUsSheet(rootContext);
                },
              ),
              _DrawerMenuItem(
                icon: CupertinoIcons.info,
                title: "من نحن",
                onTap: () {
                  final rootContext = Navigator.of(
                    context,
                    rootNavigator: true,
                  ).context;
                  context.pop();
                  showFeedbackDialog(
                    rootContext,
                    icon: CupertinoIcons.info,
                    color: AppColors.warning,
                    title: "قريباً",
                    message: "هذه الميزة ستتوفر قريباً",
                  );
                },
              ),
              const Spacer(),
              Divider(color: AppColors.lightGrey, height: 1.h),
              verticalSpace(8),
              _DrawerMenuItem(
                icon: CupertinoIcons.square_arrow_left,
                title: "تسجيل الخروج",
                iconColor: AppColors.error,
                textColor: AppColors.error,
                onTap: () async {
                  final rootContext = Navigator.of(
                    context,
                    rootNavigator: true,
                  ).context;
                  await SessionHelper.clearSession();
                  if (!context.mounted) return;
                  context.pop();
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
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactOptionTile extends StatelessWidget {
  const _ContactOptionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.productCardBg,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Row(
          children: [
            Container(
              width: 42.w,
              height: 42.w,
              decoration: const BoxDecoration(
                color: AppColors.primaryColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.white, size: 20.sp),
            ),
            horizontalSpace(14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: AppFonts.cairo,
                      fontSize: 14.sp,
                      fontWeight: FontWeightHelper.bold,
                      color: AppColors.black,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontFamily: AppFonts.cairo,
                      fontSize: 12.sp,
                      color: AppColors.darkGrey,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              CupertinoIcons.chevron_back,
              color: AppColors.grey,
              size: 16.sp,
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerMenuItem extends StatelessWidget {
  const _DrawerMenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.iconColor,
    this.textColor,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      leading: Icon(
        icon,
        color: iconColor ?? AppColors.primaryColor,
        size: 22.sp,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontFamily: AppFonts.cairo,
          fontSize: 14.sp,
          fontWeight: FontWeightHelper.medium,
          color: textColor ?? AppColors.black,
        ),
      ),
    );
  }
}
