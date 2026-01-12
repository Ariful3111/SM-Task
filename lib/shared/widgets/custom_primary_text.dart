import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sm_task/core/constants/app_colors.dart';

class CustomPrimaryText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  const CustomPrimaryText({
    super.key,
    required this.text,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      textAlign: textAlign,
      text,
      style: GoogleFonts.inter(
        fontSize: fontSize ?? 24.sp,
        fontWeight: fontWeight ?? FontWeight.w700,
        color: color ?? AppColors.primaryTextColor,
      ),
    );
  }
}
