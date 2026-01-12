import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_task/core/constants/app_colors.dart';
import 'package:sm_task/features/auth/controller/sign_up_controller.dart';
import 'package:sm_task/shared/extensions/validators/email_validator.dart';
import 'package:sm_task/shared/extensions/validators/name_validator.dart';
import 'package:sm_task/shared/extensions/validators/password_level_validator.dart';
import 'package:sm_task/shared/extensions/validators/password_validator.dart';
import 'package:sm_task/shared/widgets/custom_secondary_text.dart';
import 'package:sm_task/shared/widgets/custom_text_from_field.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    SignUpController signUpController = Get.find();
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
          controller: signUpController.emailController,
          labelText: 'Enter Your Email Address',
          validation: AutovalidateMode.onUserInteraction,
          validator: emailValidation,
        ),
        SizedBox(height: 16.h),
        CustomSecondaryText(
          text: 'Full Name',
          fontWeight: FontWeight.w500,
          color: AppColors.labelTextColor,
        ),
        SizedBox(height: 10.h),
        CustomTextFromField(
          controller: signUpController.nameController,
          labelText: 'Enter Your Full Name',
          validation: AutovalidateMode.onUserInteraction,
          validator: nameValidation,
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
            obscureText: signUpController.isShow.value ? false : true,
            controller: signUpController.passwordController,
            onChanged: (value) {
              signUpController.level.value = checkPasswordLevel(value);
            },
            labelText: 'Enter Your Password',
            validation: AutovalidateMode.onUserInteraction,
            validator: passwordValidation,
            suffixIcon: Padding(
              padding: EdgeInsets.only(right: 16.w),
              child: InkWell(
                onTap: () {
                  signUpController.isShow.value =
                      !signUpController.isShow.value;
                },
                child: Icon(
                  signUpController.isShow.value
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
