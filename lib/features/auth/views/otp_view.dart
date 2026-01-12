import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:sm_task/core/constants/app_colors.dart';
import 'package:sm_task/features/auth/controller/forgot_password_controller.dart';
import 'package:sm_task/features/auth/widgets/otp_success_dialog.dart';
import 'package:sm_task/features/auth/widgets/otp_timer.dart';
import 'package:sm_task/shared/widgets/custom_back_button.dart';
import 'package:sm_task/shared/widgets/custom_container.dart';
import 'package:sm_task/shared/widgets/custom_primary_text.dart';
import 'package:sm_task/shared/widgets/custom_span_text.dart';

class OtpView extends StatelessWidget {
  const OtpView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20.h),
          CustomBackButton(),
          SizedBox(height: 12.h),
          Center(child: CustomPrimaryText(text: 'Verify Code')),
          SizedBox(height: 8.h),
          Center(
            child: CustomSpanText(
              title: 'Please enter the code we just sent to\nemail ',
              textAlign: TextAlign.center,
              spantext:
                  Get.find<ForgotPasswordController>().passwordController.text,
              spanColor: AppColors.primaryTextColor,
            ),
          ),
          SizedBox(height: 44.h),
          Center(
            child: Pinput(
              length: 4,
              obscureText: true,
              onCompleted: (pin) {
                  showDialog(
                    context: context,
                    builder: (context) => OtpSuccessDialog(),
                  );
                },
              submittedPinTheme: PinTheme(
                width: 56.w,
                height: 56.h,
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: Color(0xFFE3E3E9),width: 1.r),
                ),
              ),
              defaultPinTheme:PinTheme(
                width: 56.w,
                height: 56.h,
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: Color(0xFFE3E3E9),width: 1.r),
                ),
              ) ,
            ),
          ),
          SizedBox(height: 144.h,),
          OtpTimer()
        ],
      ),
    );
  }
}
