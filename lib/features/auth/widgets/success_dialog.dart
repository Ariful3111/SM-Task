import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sm_task/core/constants/app_colors.dart';
import 'package:sm_task/core/constants/icons_path.dart';
import 'package:sm_task/shared/widgets/custom_primary_button.dart';
import 'package:sm_task/shared/widgets/custom_primary_text.dart';
import 'package:sm_task/shared/widgets/custom_secondary_text.dart';

class SuccessDialog extends StatelessWidget {
  const SuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.whiteColor,
      content: Container(
        height: 440,
        width: MediaQuery.widthOf(context),
        padding: EdgeInsets.zero,
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(IconsPath.star, height: 150.h,width: 200.w,),
                SizedBox(height: 24.h),
                CustomPrimaryText(
                  text: 'Successfully Registered',
                  fontWeight: FontWeight.w600,
                  fontSize: 22.sp,
                ),
                SizedBox(height: 8.h),
                CustomSecondaryText(
                  text:
                      'Your account has been registered successfully, now let\'s enjoy our features!',
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 28.h),
                CustomPrimaryButton(onTap: () {}, text: 'Continue'),
              ],
            ),
            Positioned(
              top: 0,
              right: 0,
              child: InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.close, size: 24.sp,color: Color(0xFF7E8492),),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
