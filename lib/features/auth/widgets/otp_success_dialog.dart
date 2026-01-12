import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sm_task/core/constants/app_colors.dart';
import 'package:sm_task/core/constants/icons_path.dart';
import 'package:sm_task/shared/widgets/custom_primary_button.dart';
import 'package:sm_task/shared/widgets/custom_primary_text.dart';
import 'package:sm_task/shared/widgets/custom_secondary_text.dart';

class OtpSuccessDialog extends StatelessWidget {
  const OtpSuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.whiteColor,
      content: SizedBox(
        height: 320.h,
        child: Column(
          children: [
            Image.asset(IconsPath.success, height: 134.h, width: 124.w),
            SizedBox(height: 24.h),
            CustomPrimaryText(text: 'Success'),
            SizedBox(height: 8.h),
            CustomSecondaryText(
              text: 'Your password is succesfully created',
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8.h),
            CustomPrimaryButton(onTap: () {}, text: 'Continue', width: 182.w),
          ],
        ),
      ),
    );
  }
}
