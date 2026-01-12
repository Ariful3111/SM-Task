import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sm_task/core/constants/app_colors.dart';
import 'package:sm_task/features/auth/controller/otp_controller.dart';
import 'package:sm_task/shared/widgets/custom_span_text.dart';

class OtpTimer extends StatelessWidget {
  const OtpTimer({super.key});

  @override
  Widget build(BuildContext context) {
    OtpController otpController = Get.find();
    return Obx(
      () => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomSpanText(
            title: 'Resend code in ',
            spantext:
                '00:${otpController.seconds.value.toString().padLeft(2, '0')}',
            spanColor: AppColors.primaryTextColor,
          ),
        ],
      ),
    );
  }
}
