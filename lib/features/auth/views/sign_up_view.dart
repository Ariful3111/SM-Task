import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_task/core/routes/app_routes.dart';
import 'package:sm_task/features/auth/widgets/password_level_show.dart';
import 'package:sm_task/features/auth/widgets/sign_up_form.dart';
import 'package:sm_task/features/auth/widgets/success_dialog.dart';
import 'package:sm_task/shared/widgets/custom_back_button.dart';
import 'package:sm_task/shared/widgets/custom_container.dart';
import 'package:sm_task/shared/widgets/custom_primary_button.dart';
import 'package:sm_task/shared/widgets/custom_primary_text.dart';
import 'package:sm_task/shared/widgets/custom_secondary_text.dart';
import 'package:sm_task/shared/widgets/custom_span_text.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            CustomBackButton(),
            SizedBox(height: 24.h),
            CustomPrimaryText(text: 'Welcome to Eduline'),
            SizedBox(height: 8.h),
            CustomSecondaryText(
              text:
                  'Let\'s join to Eduline learning ecosystem & meet our professional mentor. It\'s Free!',
            ),
            SizedBox(height: 36.h),
            SignUpForm(),
            SizedBox(height: 16.h),
            PasswordLevelShow(),
            SizedBox(height: 24.h),
            CustomPrimaryButton(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return SuccessDialog();
                  },
                );
              },
              text: 'Sign Up',
            ),
            SizedBox(height: 16.h),
            Center(
              child: CustomSpanText(
                title: 'Already have an account? ',
                spantext: 'Sign In',
                onTap: () {
                  Get.toNamed(AppRoutes.signInView);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
