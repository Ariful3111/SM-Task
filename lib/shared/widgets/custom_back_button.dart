import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sm_task/core/constants/app_colors.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
      },
      child: Container(
        height: 44.h,
        width: 44.w,
        padding: EdgeInsets.all(10.r),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          border: Border.all(width: 1.r, color: AppColors.borderColor),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Icon(Icons.arrow_back_ios_new_outlined, size: 20.sp),
        ),
      ),
    );
  }
}
