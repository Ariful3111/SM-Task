import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sm_task/core/constants/app_colors.dart';
import 'package:sm_task/core/constants/icons_path.dart';
import 'package:sm_task/shared/widgets/custom_secondary_text.dart';

class LanguageSelectedButton extends StatelessWidget {
  const LanguageSelectedButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 17.4.w),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(IconsPath.ok, height: 6.81.h, width: 10.21.w),
          SizedBox(width: 8.w,),
          CustomSecondaryText(
            text: 'Selected',
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: AppColors.whiteColor,
          ),
        ],
      ),
    );
  }
}
