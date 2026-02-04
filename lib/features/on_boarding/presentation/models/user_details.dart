class OnboardingModel {
  final String quote;
  final String nextAction;
  final String imagePath;

  const OnboardingModel({
    required this.quote,
    required this.nextAction,
    required this.imagePath,
  });
  static List<OnboardingModel> onboardingList = [
    OnboardingModel(
      quote: 'Your search for the next dream job is over',
      nextAction: 'Start Searching',
      imagePath: 'assets/images/onboardin1.svg',
    ),
    OnboardingModel(
      quote: 'Discover opportunities at top companies',
      nextAction: 'Explore Jobs',
      imagePath: 'assets/images/onboardin1.svg',
    ),
    OnboardingModel(
      quote: 'Join millions finding their perfect role',
      nextAction: 'Join Now',
      imagePath: 'assets/images/onboardin1.svg',
    ),
  ];
}
