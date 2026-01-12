import 'package:get/get.dart';
import 'package:sm_task/core/routes/app_routes.dart';
import 'package:sm_task/features/auth/bindings/auth_bindings.dart';
import 'package:sm_task/features/auth/views/forgot_password_view.dart';
import 'package:sm_task/features/auth/views/otp_view.dart';
import 'package:sm_task/features/auth/views/reset_password_view.dart';
import 'package:sm_task/features/auth/views/sign_in_view.dart';
import 'package:sm_task/features/auth/views/sign_up_view.dart';
import 'package:sm_task/features/location_access/bindings/location_access_bindings.dart';
import 'package:sm_task/features/location_access/views/language_view.dart';
import 'package:sm_task/features/location_access/views/location_access_view.dart';
import 'package:sm_task/features/welcome_screens/bindings/welcome_bindings.dart';
import 'package:sm_task/features/welcome_screens/views/onboarding_view.dart';
import 'package:sm_task/features/welcome_screens/views/splash_view.dart';
final List<GetPage> appRoutes = [
  GetPage(name: AppRoutes.splashView, page: ()=>SplashView(),binding: WelcomeBindings()),
  GetPage(name: AppRoutes.onboardingView, page: ()=>OnboardingView(),binding: WelcomeBindings()),
  GetPage(name: AppRoutes.signInView, page: ()=>SignInView(),binding: AuthBindings()),
  GetPage(name: AppRoutes.signupView, page: ()=>SignUpView(),binding: AuthBindings()),
  GetPage(name: AppRoutes.forgotPasswordView, page: ()=>ForgotPasswordView(),binding: AuthBindings()),
  GetPage(name: AppRoutes.resetPasswordView, page: ()=>ResetPasswordView(),binding: AuthBindings()),
  GetPage(name: AppRoutes.otpView, page: ()=>OtpView(),binding: AuthBindings()),
  GetPage(name: AppRoutes.locationAccessView, page: ()=>LocationAccessView(),binding: LocationAccessBindings()),
  GetPage(name: AppRoutes.languageView, page: ()=>LanguageView(),binding: LocationAccessBindings()),
];
