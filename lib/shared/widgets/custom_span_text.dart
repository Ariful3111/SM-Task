import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sm_task/core/constants/app_colors.dart';

class CustomSpanText extends StatelessWidget {
  final String title;
  final String spantext;
  final Color? color;
  final Color? spanColor;
  final double? fontSize;
  final double? spanFontSize;
  final FontWeight? fontWeight;
  final FontWeight? spanFontWeight;
  final VoidCallback? onTap;
  final double? leftPadding;
  final double? rightPadding;
  final double? topPadding;
  final double? bottomPadding;
  final TextStyle? textStyle;
  final TextDecoration? spanDecoration;
  final TextDecoration? textDecoration;
  final TextAlign? textAlign;
  const CustomSpanText({
    super.key,
    required this.title,
    required this.spantext,
    this.color,
    this.spanColor,
    this.fontSize,
    this.spanFontSize,
    this.fontWeight,
    this.spanFontWeight,
    this.onTap,
    this.leftPadding,
    this.rightPadding,
    this.topPadding,
    this.bottomPadding,
    this.textStyle,
    this.spanDecoration,
    this.textDecoration,  this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: textAlign??TextAlign.center,
      text: TextSpan(
        text: title,
        style: GoogleFonts.inter(
          color: color ?? AppColors.secondaryTextColor,
          fontSize: fontSize ?? 14.sp,
          fontWeight: fontWeight ?? FontWeight.w400,
          decoration: textDecoration,
        ),
        children: [
          TextSpan(
            text: spantext,
            recognizer: TapGestureRecognizer()..onTap = onTap,
            style:
                textStyle ??
                GoogleFonts.inter(
                  color: spanColor ?? AppColors.primaryColor,
                  fontSize: spanFontSize ?? 14.sp,
                  fontWeight: spanFontWeight ?? FontWeight.w500,
                  decoration: spanDecoration,
                ),
          ),
        ],
      ),
    );
  }
}