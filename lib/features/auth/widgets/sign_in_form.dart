import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_task/core/constants/app_colors.dart';
import 'package:sm_task/core/routes/app_routes.dart';
import 'package:sm_task/features/auth/controller/sign_in_controller.dart';
import 'package:sm_task/shared/extensions/validators/email_validator.dart';
import 'package:sm_task/shared/extensions/validators/password_validator.dart';
import 'package:sm_task/shared/widgets/custom_secondary_text.dart';
import 'package:sm_task/shared/widgets/custom_text_from_field.dart';

class SignInForm extends StatelessWidget {
  const SignInForm({super.key});

  @override
  Widget build(BuildContext context) {
    SignInController signInController = Get.find();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomSecondaryText(
          text: 'Email Address',
          fontWeight: FontWeight.w500,
          color: AppColors.labelTextColor,
        ),
        SizedBox(height: 10.h),
        CustomTextFromField(
          controller: signInController.emailController,
          labelText: 'Enter Your Email Address',
          validation: AutovalidateMode.onUserInteraction,
          validator: emailValidation,
        ),
        SizedBox(height: 16.h),
        CustomSecondaryText(
          text: 'Password',
          fontWeight: FontWeight.w500,
          color: AppColors.labelTextColor,
        ),
        SizedBox(height: 10.h),
        Obx(
          () => CustomTextFromField(
            obscureText: signInController.isShow.value ? false : true,
            controller: signInController.passwordController,
            labelText: 'Enter Your Password',
            validation: AutovalidateMode.onUserInteraction,
            validator: passwordValidation,
            suffixIcon: Padding(
              padding: EdgeInsets.only(right: 16.w),
              child: InkWell(
                onTap: () {
                  signInController.isShow.value =
                      !signInController.isShow.value;
                },
                child: Icon(
                  signInController.isShow.value
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 16.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Obx(
                  () => Checkbox(
                    visualDensity: VisualDensity.compact,
                    activeColor: AppColors.primaryColor,
                    checkColor: AppColors.whiteColor,
                    value: signInController.isRemember.value,
                    onChanged: (value) {
                      signInController.isRemember.value = value!;
                    },
                  ),
                ),
                SizedBox(width: 8.w),
                CustomSecondaryText(
                  text: 'Remember Me',
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF64748B),
                ),
              ],
            ),
            InkWell(
              onTap: () {
                Get.toNamed(AppRoutes.forgotPasswordView);
              },
              child: CustomSecondaryText(
                text: 'Forgot Password',
                fontWeight: FontWeight.w500,
                color: Color(0xFF64748B),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
