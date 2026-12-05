class OnBoardingPageModel {
  const OnBoardingPageModel({
    required this.imagePath,
    required this.title,
    required this.buttonText,
    this.subtitle,
  });

  final String imagePath;
  final String title;
  final String? subtitle;
  final String buttonText;
}
