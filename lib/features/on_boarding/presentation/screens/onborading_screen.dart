import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:landit/core/theme/app_shadows.dart';
import 'package:landit/core/theme/extensions/theme_extension.dart';
import 'package:landit/features/on_boarding/presentation/models/user_details.dart';

class OnboradingScreen extends StatelessWidget {
  const OnboradingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: AppColors.secondaryDark,
      body: Center(
        child: PageView.builder(
          itemCount: OnboardingModel.onboardingList.length,
          itemBuilder: (context, index) {
            final item = OnboardingModel.onboardingList[index];
            return SafeArea(
              bottom: false,
              child: Column(
                // mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 30.w,
                      vertical: 20.h,
                    ),
                    child: Column(
                      // crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          textAlign: TextAlign.center,
                          item.quote,
                          style: context.textTheme.headlineLarge,
                        ),
                        SizedBox(height: 40.h),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shadowColor: Color(
                              0xff5424FD,
                            ).withValues(alpha: 0.6),
                            elevation: 10.r,
                          ),
                          onPressed: () {},
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(item.nextAction),
                              SizedBox(width: 8.w),
                              Icon(Icons.arrow_forward_outlined),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Spacer(),
                  SvgPicture.asset(item.imagePath, fit: BoxFit.cover),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
