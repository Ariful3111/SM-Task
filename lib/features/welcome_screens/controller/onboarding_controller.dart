import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sm_task/core/constants/icons_path.dart';
import 'package:sm_task/core/routes/app_routes.dart';

class OnboardingController extends GetxController {
   RxInt currentPage = 0.obs;
  PageController pageController = PageController();
  final List onboardingList = [
    {
      'icon': IconsPath.onboarding,
      'title': 'Best online courses\nin the world',
      'subTitle':
          'Now you can learn anywhere, anytime, even if there is no internet access!',
    },
    {
      'icon': IconsPath.onboarding2,
      'title': 'Explore your new skill\ntoday',
      'subTitle':
          'Our platform is designed to help you explore new skills. Let’s learn & grow with Eduline!',
    },
  ];
  void onClickIndicator(int index) {
    currentPage.value = index;
    pageController.animateToPage(
      currentPage.value,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void nextPage() {
    if (!pageController.hasClients) return;
if (currentPage.value == 1) {
     Get.offAllNamed(AppRoutes.signInView);
    }
    if (currentPage.value < onboardingList.length - 1) {
      currentPage.value++;
      pageController.animateToPage(
        currentPage.value,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  
}
