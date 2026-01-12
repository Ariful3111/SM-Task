import 'package:get/get.dart';
import 'package:sm_task/features/auth/controller/forgot_password_controller.dart';
import 'package:sm_task/features/auth/controller/otp_controller.dart';
import 'package:sm_task/features/auth/controller/reset_password_controller.dart';
import 'package:sm_task/features/auth/controller/sign_in_controller.dart';
import 'package:sm_task/features/auth/controller/sign_up_controller.dart';

class AuthBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SignInController());
    Get.lazyPut(() => SignUpController());
    Get.lazyPut(() => ForgotPasswordController());
    Get.lazyPut(() => ResetPasswordController());
    Get.lazyPut(() => OtpController());
  }
}
