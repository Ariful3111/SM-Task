import 'package:get/get.dart';
import 'package:sm_task/features/welcome_screens/controller/onboarding_controller.dart';
import 'package:sm_task/features/welcome_screens/controller/splash_controller.dart';

class WelcomeBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => OnboardingController());
    Get.lazyPut(() => SplashController());
  }
}
