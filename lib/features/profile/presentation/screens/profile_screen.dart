import "dart:io";

import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/shared_reference_helpers/session_helper.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/core/widgets/custom_app_bar.dart";
import "package:gharsa/core/widgets/custom_app_bar_with_no_leading.dart";
import "package:gharsa/core/widgets/custom_feedback_dialog.dart";
import "package:gharsa/core/widgets/custom_text_field.dart";
import "package:gharsa/core/widgets/logout_confirmation_dialog.dart";
import "package:gharsa/core/widgets/profile_avatar.dart";
import "package:image_picker/image_picker.dart";

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, this.showBackButton = false});

  final bool showBackButton;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  final ImagePicker _imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();
    final name = SessionHelper.displayName.trim().isNotEmpty
        ? SessionHelper.displayName
        : "مستخدم غرسة";
    final email = SessionHelper.email.trim();
    _nameController = TextEditingController(text: name);
    _emailController = TextEditingController(text: email);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _pickProfileImage() async {
    try {
      final picked = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );
      if (picked == null) return;
      await SessionHelper.saveProfileImage(picked.path);
    } on Object {
      if (!mounted) return;
      showFeedbackDialog(
        context,
        icon: CupertinoIcons.exclamationmark_circle,
        color: AppColors.error,
        title: "خطأ",
        message: "تعذر اختيار الصورة، يرجى المحاولة مرة أخرى",
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayName = SessionHelper.displayName.trim().isNotEmpty
        ? SessionHelper.displayName
        : "مستخدم غرسة";

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: widget.showBackButton
          ? const CustomAppBar(
              text: "الحساب الخاص بي",
              color: AppColors.black,
              leadingIcon: CupertinoIcons.chevron_forward,
            )
          : const CustomAppBarWithNoLeading(text: "الحساب الخاص بي"),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Center(
              child: GestureDetector(
                onTap: _pickProfileImage,
                child: ValueListenableBuilder<String>(
                  valueListenable: SessionHelper.profileImageNotifier,
                  builder: (context, imagePath, _) {
                    final hasImage =
                        imagePath.trim().isNotEmpty &&
                        File(imagePath).existsSync();
                    return Stack(
                      clipBehavior: .none,
                      children: [
                        ProfileAvatar(radius: 54.r),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            width: 34.w,
                            height: 34.h,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              shape: .circle,
                              border: .all(
                                color: AppColors.primaryColor,
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.black.withValues(alpha: 0.1),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Icon(
                              hasImage
                                  ? CupertinoIcons.pencil
                                  : CupertinoIcons.camera_fill,
                              color: AppColors.primaryColor,
                              size: 16.sp,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
            verticalSpace(14),
            Text(
              displayName,
              textAlign: .center,
              style: TextStyle(
                fontFamily: AppFonts.cairo,
                fontSize: 18.sp,
                fontWeight: FontWeightHelper.bold,
                color: AppColors.black,
              ),
            ),
            verticalSpace(32),
            Text(
              "الإسم بالكامل",
              style: TextStyle(
                fontFamily: AppFonts.cairo,
                fontSize: 13.sp,
                fontWeight: FontWeightHelper.semiBold,
                color: AppColors.darkGrey,
              ),
            ),
            verticalSpace(8),
            CustomTextFormField(
              controller: _nameController,
              hintText: "الإسم بالكامل",
              readOnly: true,
              enabled: false,
            ),
            verticalSpace(20),
            Text(
              "الإيميل",
              style: TextStyle(
                fontFamily: AppFonts.cairo,
                fontSize: 13.sp,
                fontWeight: FontWeightHelper.semiBold,
                color: AppColors.darkGrey,
              ),
            ),
            verticalSpace(8),
            CustomTextFormField(
              controller: _emailController,
              hintText: "الإيميل",
              readOnly: true,
              enabled: false,
            ),
            verticalSpace(32),
            OutlinedButton.icon(
              onPressed: () => showLogoutConfirmationDialog(context),
              icon: Icon(
                CupertinoIcons.square_arrow_left,
                color: AppColors.error,
                size: 20.sp,
              ),
              label: Text(
                "تسجيل الخروج",
                style: TextStyle(
                  fontFamily: AppFonts.cairo,
                  fontSize: 15.sp,
                  fontWeight: FontWeightHelper.bold,
                  color: AppColors.error,
                ),
              ),
              style: OutlinedButton.styleFrom(
                minimumSize: Size.fromHeight(52.h),
                backgroundColor: AppColors.error.withValues(alpha: 0.08),
                side: BorderSide(color: AppColors.error.withValues(alpha: 0.4)),
                shape: RoundedRectangleBorder(borderRadius: .circular(14.r)),
              ),
            ),
            verticalSpace(100),
          ],
        ),
      ),
    );
  }
}
// 216
