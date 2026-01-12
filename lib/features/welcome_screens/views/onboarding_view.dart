import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_task/core/constants/app_colors.dart';
import 'package:sm_task/features/welcome_screens/controller/onboarding_controller.dart';
import 'package:sm_task/shared/widgets/custom_container.dart';
import 'package:sm_task/shared/widgets/custom_primary_button.dart';
import 'package:sm_task/shared/widgets/custom_primary_text.dart';
import 'package:sm_task/shared/widgets/custom_secondary_text.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    OnboardingController onboardingController = Get.find();
    return CustomContainer(
      body: Stack(
        children: [
          PageView(
            controller: onboardingController.pageController,
            onPageChanged: (value) {
              onboardingController.currentPage.value = value;
            },
            children: List.generate(
              onboardingController.onboardingList.length,
              (index) {
                final list = onboardingController.onboardingList[index];
                return Column(
                  children: [
                    SizedBox(height: 20.h),
                    Image.asset(list['icon'], height: 327.h, width: 327.w),
                    SizedBox(height: 56.h),
                    CustomPrimaryText(
                      text: list['title'],
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 8.h),
                    CustomSecondaryText(
                      text: list['subTitle'],
                      textAlign: TextAlign.center,
                    ),
                  ],
                );
              },
            ),
          ),
          Positioned(
            bottom: 180.h,
            left: MediaQuery.widthOf(context) / 2.5,
            right: MediaQuery.widthOf(context) / 2.5,
            child: SmoothPageIndicator(
              controller: onboardingController.pageController,
              onDotClicked: onboardingController.onClickIndicator,
              effect: WormEffect(
                dotColor: AppColors.inactiveDotColor,
                activeDotColor: AppColors.primaryColor,
                dotHeight: 8.h,
                dotWidth: 8.w,
              ),
              count: onboardingController.onboardingList.length,
            ),
          ),
          Positioned(
            bottom: 30.h,
            left: 0,
            right: 0,
            child: Obx(
              () => CustomPrimaryButton(
                onTap: onboardingController.nextPage,
                text: onboardingController.currentPage.value == 1
                    ? 'Get Started'
                    : 'Next',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
