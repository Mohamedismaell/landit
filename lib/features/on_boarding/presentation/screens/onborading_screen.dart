import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:landit/core/theme/extensions/theme_extension.dart';
import 'package:landit/features/on_boarding/presentation/widgets/onboarding_pages.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboradingScreen extends StatelessWidget {
  const OnboradingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final PageController pageController = PageController();
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            SizedBox(height: 15.h),
            SmoothPageIndicator(
              controller: pageController,
              count: 3,
              effect: ExpandingDotsEffect(
                dotColor: context.colorTheme.surface,
                activeDotColor: context.colorTheme.primary,
              ),
              onDotClicked: (index) {},
            ),
            SizedBox(height: 15.h),
            OnboardingPages(pageController: pageController),
          ],
        ),
      ),
    );
  }
}
