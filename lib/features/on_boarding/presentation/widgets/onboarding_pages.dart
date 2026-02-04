import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:landit/core/theme/extensions/theme_extension.dart';
import 'package:landit/features/on_boarding/presentation/models/user_details.dart';

class OnboardingPages extends StatelessWidget {
  const OnboardingPages({super.key, required this.pageController});
  final PageController pageController;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PageView.builder(
        controller: pageController,
        itemCount: OnboardingModel.onboardingList.length,
        itemBuilder: (context, index) {
          final item = OnboardingModel.onboardingList[index];
          return Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.w),
                child: Column(
                  children: [
                    Text(
                      textAlign: TextAlign.center,
                      item.quote,
                      style: context.textTheme.headlineLarge,
                    ),
                    SizedBox(height: 15.h),

                    SizedBox(height: 15.h),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shadowColor: Color(0xff5424FD).withValues(alpha: 0.6),
                        elevation: 10.r,
                      ),
                      onPressed: () {
                        pageController.page == 2
                            ? null
                            : pageController.nextPage(
                                duration: Duration(milliseconds: 400),
                                curve: Curves.easeIn,
                              );
                        print(pageController.page);
                      },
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
              SizedBox(height: 50.h),
              Expanded(
                child: SvgPicture.asset(
                  item.imagePath,
                  width: MediaQuery.sizeOf(context).width,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
