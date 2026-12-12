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
import "package:gharsa/features/home/presentation/widgets/drawer_menu_item.dart";
import "package:gharsa/features/root/cubit/root_cubit.dart";

class CustomHomeDrawer extends StatelessWidget {
  const CustomHomeDrawer({super.key});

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
        borderRadius: BorderRadiusDirectional.horizontal(
          end: Radius.circular(24.r),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: .symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Row(
                children: [
                  Container(
                    width: 52.w,
                    height: 52.h,
                    decoration: const BoxDecoration(
                      color: AppColors.primaryColor,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.person,
                      color: AppColors.white,
                      size: 28.sp,
                    ),
                  ),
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
              DrawerMenuItem(
                icon: Icons.person_outline,
                title: "الحساب الخاص بي",
                onTap: () {
                  context.pop();
                  context.read<RootCubit>().changeTab(3);
                },
              ),
              DrawerMenuItem(
                icon: Icons.grid_view_outlined,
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
              DrawerMenuItem(
                icon: Icons.notifications_none_rounded,
                title: "الإشعارات",
                onTap: () {
                  final rootContext = Navigator.of(
                    context,
                    rootNavigator: true,
                  ).context;
                  context.pop();
                  showFeedbackDialog(
                    rootContext,
                    icon: Icons.notifications_off_outlined,
                    color: AppColors.warning,
                    title: "تنبيه",
                    message: "الإشعارات غير متاحة حالياً",
                  );
                },
              ),
              DrawerMenuItem(
                icon: Icons.headset_mic_outlined,
                title: "تواصل معنا",
                onTap: () {
                  final rootContext = Navigator.of(
                    context,
                    rootNavigator: true,
                  ).context;
                  context.pop();
                  showFeedbackDialog(
                    rootContext,
                    icon: Icons.info_outline,
                    color: AppColors.warning,
                    title: "قريباً",
                    message: "هذه الميزة ستتوفر قريباً",
                  );
                },
              ),
              DrawerMenuItem(
                icon: Icons.info_outline,
                title: "من نحن",
                onTap: () {
                  final rootContext = Navigator.of(
                    context,
                    rootNavigator: true,
                  ).context;
                  context.pop();
                  showFeedbackDialog(
                    rootContext,
                    icon: Icons.info_outline,
                    color: AppColors.warning,
                    title: "قريباً",
                    message: "هذه الميزة ستتوفر قريباً",
                  );
                },
              ),
              const Spacer(),
              Divider(color: AppColors.lightGrey, height: 1.h),
              verticalSpace(8),
              DrawerMenuItem(
                icon: Icons.logout,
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
                    icon: Icons.logout,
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

// 242
