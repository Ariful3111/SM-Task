import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sm_task/core/constants/app_colors.dart';

class CustomContainer extends StatelessWidget {
  final PreferredSizeWidget? appbar;
  final Widget body;
  final Color? bgColor;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  const CustomContainer({
    super.key,
    this.appbar,
    required this.body,
    this.bgColor,
    this.padding,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbar,
      backgroundColor: bgColor??AppColors.whiteColor,
      body: SafeArea(
        child: Padding(
          padding:padding??EdgeInsets.symmetric(horizontal: 24.w),
          child: body,
        ),
      ),
    );
  }
}
