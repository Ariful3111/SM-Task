import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_task/core/constants/app_colors.dart';
import 'package:sm_task/core/routes/app_routes.dart';
import 'package:sm_task/features/auth/controller/reset_password_controller.dart';
import 'package:sm_task/shared/extensions/validators/password_validator.dart';
import 'package:sm_task/shared/widgets/custom_back_button.dart';
import 'package:sm_task/shared/widgets/custom_container.dart';
import 'package:sm_task/shared/widgets/custom_primary_button.dart';
import 'package:sm_task/shared/widgets/custom_primary_text.dart';
import 'package:sm_task/shared/widgets/custom_secondary_text.dart';
import 'package:sm_task/shared/widgets/custom_text_from_field.dart';

class ResetPasswordView extends StatelessWidget {
  const ResetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    ResetPasswordController resetPasswordController = Get.find();
    return CustomContainer(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20.h),
          CustomBackButton(),
          SizedBox(height: 12.h),
          Center(child: CustomPrimaryText(text: 'Reset Password')),
          SizedBox(height: 8.h),
          Center(
            child: CustomSecondaryText(
              text:
                  'Your password must be at least 8 characters long and include a combination of letters, numbers',
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 14.h),
          CustomSecondaryText(
            text: 'New Password',
            fontWeight: FontWeight.w500,
            color: AppColors.labelTextColor,
          ),
          SizedBox(height: 10.h),
          Obx(
            () => CustomTextFromField(
              obscureText: resetPasswordController.isShow.value ? false : true,
              controller: resetPasswordController.passwordController,
              labelText: 'Enter New Password',
              validation: AutovalidateMode.onUserInteraction,
              validator: passwordValidation,
              suffixIcon: Padding(
                padding: EdgeInsets.only(right: 16.w),
                child: InkWell(
                  onTap: () {
                    resetPasswordController.isShow.value =
                        !resetPasswordController.isShow.value;
                  },
                  child: Icon(
                    resetPasswordController.isShow.value
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 20.h),
          CustomSecondaryText(
            text: 'Confirm New Password',
            fontWeight: FontWeight.w500,
            color: AppColors.labelTextColor,
          ),
          SizedBox(height: 10.h),
          Obx(
            () => CustomTextFromField(
              obscureText: resetPasswordController.isConfirmShow.value ? false : true,
              controller: resetPasswordController.confirmController,
              validation: AutovalidateMode.onUserInteraction,
              validator: (String? value) {
                final text = (value ?? '').trim();
                if (text != resetPasswordController.passwordController.text) {
                  return 'Password Did Not Matched';
                }
                return null;
              },
              labelText: 'Re-Type Password',
              suffixIcon: Padding(
                padding: EdgeInsets.only(right: 16.w),
                child: InkWell(
                  onTap: () {
                    resetPasswordController.isConfirmShow.value =
                        !resetPasswordController.isConfirmShow.value;
                  },
                  child: Icon(
                    resetPasswordController.isConfirmShow.value
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 32.h),
          CustomPrimaryButton(
            onTap: () {
              Get.toNamed(AppRoutes.otpView);
            },
            text: 'Submit',
          ),
        ],
      ),
    );
  }
}
