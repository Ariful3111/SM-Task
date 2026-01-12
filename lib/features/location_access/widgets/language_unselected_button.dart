import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sm_task/shared/widgets/custom_secondary_text.dart';

class LanguageUnselectedButton extends StatelessWidget {
  const LanguageUnselectedButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36.h,
      width: 76.w,
     decoration: BoxDecoration(
      color: Color(0xFFF6F6F6),
      border: Border.all(width: 1.r,color: Color(0xFFEBEBEB)),
      borderRadius: BorderRadius.circular(8.r)
     ),
     child: Center(
      child: CustomSecondaryText(text: 'Select',fontSize: 12.sp,fontWeight: FontWeight.w500,color: Color(0xFFAEAEB2),),
     ),
    );
  }
}