import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_task/core/constants/app_colors.dart';
import 'package:sm_task/core/routes/app_routes.dart';
import 'package:sm_task/features/auth/controller/forgot_password_controller.dart';
import 'package:sm_task/shared/widgets/custom_back_button.dart';
import 'package:sm_task/shared/widgets/custom_container.dart';
import 'package:sm_task/shared/widgets/custom_primary_button.dart';
import 'package:sm_task/shared/widgets/custom_primary_text.dart';
import 'package:sm_task/shared/widgets/custom_secondary_text.dart';
import 'package:sm_task/shared/widgets/custom_text_from_field.dart';

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    ForgotPasswordController forgotPasswordController = Get.find();
    return CustomContainer(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20.h),
          CustomBackButton(),
          SizedBox(height: 12.h),
          Center(child: CustomPrimaryText(text: 'Forgot Password')),
          SizedBox(height: 8.h),
          Center(
            child: CustomSecondaryText(
              text:
                  'Enter your email, we will send a\nverification code to email',
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 36.h),
          CustomSecondaryText(
            text: 'Email Address',
            fontWeight: FontWeight.w500,
            color: AppColors.labelTextColor,
          ),
          SizedBox(height: 10.h),
          CustomTextFromField(
            controller: forgotPasswordController.passwordController,
            labelText: 'Enter Your Email Address',
          ),
          SizedBox(height: 40.h),
          CustomPrimaryButton(
            onTap: () {
              Get.toNamed(AppRoutes.resetPasswordView);
            },
            text: 'Continue',
          ),
        ],
      ),
    );
  }
}
