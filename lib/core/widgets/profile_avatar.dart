import "dart:io";

import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:gharsa/core/helpers/shared_reference_helpers/session_helper.dart";
import "package:gharsa/core/theming/app_colors.dart";

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, required this.radius});

  final double radius;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: SessionHelper.profileImageNotifier,
      builder: (context, imagePath, _) {
        final hasFile =
            imagePath.trim().isNotEmpty && File(imagePath).existsSync();
        return CircleAvatar(
          radius: radius,
          backgroundColor: AppColors.primaryColor,
          backgroundImage: hasFile ? FileImage(File(imagePath)) : null,
          child: hasFile
              ? null
              : Icon(
                  CupertinoIcons.person_fill,
                  color: AppColors.white,
                  size: radius,
                ),
        );
      },
    );
  }
}
