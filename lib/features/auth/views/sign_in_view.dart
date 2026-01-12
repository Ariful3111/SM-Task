import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_task/core/constants/icons_path.dart';
import 'package:sm_task/core/routes/app_routes.dart';
import 'package:sm_task/features/auth/widgets/sign_in_form.dart';
import 'package:sm_task/shared/widgets/custom_container.dart';
import 'package:sm_task/shared/widgets/custom_primary_button.dart';
import 'package:sm_task/shared/widgets/custom_primary_text.dart';
import 'package:sm_task/shared/widgets/custom_secondary_text.dart';
import 'package:sm_task/shared/widgets/custom_span_text.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 60.h),
            Image.asset(IconsPath.bulb, height: 70.h, width: 70.w),
            SizedBox(height: 16.h),
            Center(child: CustomPrimaryText(text: 'Welcome Back!')),
            SizedBox(height: 8.h),
            Center(
              child: CustomSecondaryText(
                text: 'Please login first to start your Theory Test.',
              ),
            ),
            SizedBox(height: 41.h),
            SignInForm(),
            SizedBox(height: 24.h),
            CustomPrimaryButton(
              onTap: () {
                Get.toNamed(AppRoutes.locationAccessView);
              },
              text: 'Sign In',
            ),
            SizedBox(height: 16.h),
            CustomSpanText(
              title: 'New to Theory Test? ',
              spantext: 'Create Account',
              onTap: () {
                Get.toNamed(AppRoutes.signupView);
              },
            ),
          ],
        ),
      ),
    );
  }
}
