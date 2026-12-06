import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/constants/app_assets.dart";
import "package:gharsa/core/helpers/extensions/navigation_extension.dart";
import "package:gharsa/core/helpers/shared_reference_helpers/session_helper.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/widgets/custom_button.dart";
import "package:gharsa/features/on_boarding/widgets/on_boarding_indicator.dart";
import "package:gharsa/features/on_boarding/widgets/on_boarding_page_item.dart";
import "package:gharsa/features/on_boarding/widgets/on_boarding_page_model.dart";

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  late final PageController _pageController;
  int _currentPage = 0;

  static const List<OnBoardingPageModel> _screens = [
    OnBoardingPageModel(
      imagePath: AppAssets.onBoardingOne,
      title: "تتوفر لدينا خضروات طازجة يوميا بجودة عالية",
      buttonText: "التالي",
    ),
    OnBoardingPageModel(
      imagePath: AppAssets.onBoardingTwo,
      title: "استمتعوا بالنكهة الطازجة مع محاصيلنا الورقية وفواكهنا الشهية",
      buttonText: "التالي",
    ),
    OnBoardingPageModel(
      imagePath: AppAssets.onBoardingThree,
      title: "إمتلك كل ما تحتاج",
      subtitle: "محاصيل آمنة و خدمات متميزة",
      buttonText: "تصفح الان",
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _onButtonPressed() async {
    if (_currentPage < _screens.length - 1) {
      await _pageController.animateToPage(
        _currentPage + 1,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
      return;
    }

    await SessionHelper.setHasSeenOnboarding();
    if (mounted) {
      context.pushNamedAndRemoveAll(Routes.authEntryScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkForestGreen,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _screens.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) =>
                OnBoardingPageItem(page: _screens[index]),
          ),
          Positioned(
            left: 24.w,
            right: 24.w,
            bottom: 48.h,
            child: Column(
              mainAxisSize: .min,
              children: [
                CustomButton(
                  text: _screens[_currentPage].buttonText,
                  onPressed: _onButtonPressed,
                  color: AppColors.primaryColor,
                  textColor: AppColors.white,
                  height: 48.h,
                  borderRadius: 12.r,
                ),
                verticalSpace(24),
                OnBoardingIndicator(
                  itemCount: _screens.length,
                  currentIndex: _currentPage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
