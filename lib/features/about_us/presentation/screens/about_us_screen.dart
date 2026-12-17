import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/core/widgets/custom_app_bar.dart";
import "package:gharsa/core/widgets/custom_feedback_dialog.dart";
import "package:url_launcher/url_launcher.dart";

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  Future<void> _launchEmail(BuildContext context) async {
    final uri = Uri.parse("mailto:ismailmagdy920@gmail.com");
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        showFeedbackDialog(
          context,
          icon: CupertinoIcons.exclamationmark_circle,
          color: AppColors.error,
          title: "تعذر الفتح",
          message: "تعذر فتح تطبيق البريد الإلكتروني",
        );
      }
    } on Object {
      if (!context.mounted) return;
      showFeedbackDialog(
        context,
        icon: CupertinoIcons.exclamationmark_circle,
        color: AppColors.error,
        title: "تعذر الفتح",
        message: "تعذر فتح تطبيق البريد الإلكتروني",
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        text: "من نحن",
        color: AppColors.black,
        leadingIcon: CupertinoIcons.chevron_forward,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Icon(
                CupertinoIcons.info_circle,
                size: 72.sp,
                color: AppColors.primaryColor,
              ),
            ),
            verticalSpace(12),
            Text(
              "حول غرسة",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppFonts.cairo,
                fontSize: 20.sp,
                fontWeight: FontWeightHelper.bold,
                color: AppColors.black,
              ),
            ),
            verticalSpace(24),
            const _AboutSection(
              heading: "مرحباً بك في غرسة!",
              body:
                  "في غرسة، نهدف إلى توفير أفضل المنتجات الزراعية الطازجة بطريقة صحية وسهلة. نحن منصة تجارة إلكترونية حديثة تهدف إلى تلبية احتياجاتك من الخضروات والفواكه الطازجة بجودة عالية وأسعار مناسبة.",
            ),
            verticalSpace(18),
            const _AboutSection(
              heading: "مهمتنا",
              body:
                  "نؤمن بأن الغذاء الصحي يجب أن يكون متاحاً للجميع. مهمتنا هي تقديم تجربة تسوق سهلة وسريعة لمنتجات طازجة مباشرة من المزرعة إلى باب بيتك.",
            ),
            verticalSpace(18),
            Text(
              "لماذا تختار غرسة؟",
              style: TextStyle(
                fontFamily: AppFonts.cairo,
                fontSize: 16.sp,
                fontWeight: FontWeightHelper.bold,
                color: AppColors.primaryColor,
              ),
            ),
            verticalSpace(8),
            const _BulletText("• منتجات طازجة مختارة بعناية."),
            const _BulletText("• جودة مضمونة من أفضل المزارع."),
            const _BulletText("• توصيل سريع وآمن لجميع المناطق."),
            const _BulletText("• سياسة استرجاع سهلة في حال لم تكن راضياً."),
            verticalSpace(18),
            const _AboutSection(
              heading: "تواصل معنا",
              body: "لديك استفسار أو اقتراح؟ يسعدنا تواصلك معنا في أي وقت.",
            ),
            verticalSpace(8),
            GestureDetector(
              onTap: () => _launchEmail(context),
              child: Text(
                "البريد الإلكتروني: ismailmagdy920@gmail.com",
                style: TextStyle(
                  fontFamily: AppFonts.cairo,
                  fontSize: 14.sp,
                  fontWeight: FontWeightHelper.semiBold,
                  color: AppColors.linkBlue,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
            verticalSpace(24),
          ],
        ),
      ),
    );
  }
}

class _AboutSection extends StatelessWidget {
  const _AboutSection({required this.heading, required this.body});

  final String heading;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: TextStyle(
            fontFamily: AppFonts.cairo,
            fontSize: 16.sp,
            fontWeight: FontWeightHelper.bold,
            color: AppColors.primaryColor,
          ),
        ),
        verticalSpace(6),
        Text(
          body,
          style: TextStyle(
            fontFamily: AppFonts.cairo,
            fontSize: 14.sp,
            height: 1.7,
            color: AppColors.darkGrey,
          ),
        ),
      ],
    );
  }
}

class _BulletText extends StatelessWidget {
  const _BulletText(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: AppFonts.cairo,
          fontSize: 14.sp,
          height: 1.6,
          color: AppColors.darkGrey,
        ),
      ),
    );
  }
}
