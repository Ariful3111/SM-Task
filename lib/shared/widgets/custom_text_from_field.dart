import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sm_task/core/constants/app_colors.dart';
import 'package:sm_task/shared/widgets/custom_secondary_text.dart';

class CustomTextFromField extends StatelessWidget {
  final String? hintText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool? obscureText;
  final TextInputType? keyboardType;
  final FontWeight? fontWeight;
  final BorderRadius? borderRadius;
  final TextEditingController controller;
  final TextDirection? textDirection;
  final String labelText;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final bool? readOnly;
  final AutovalidateMode? validation;
  final Color? fillColor;
  const CustomTextFromField({
    super.key,
    this.hintText,
    this.suffixIcon,
    this.prefixIcon,
    this.obscureText,
    this.keyboardType,
    this.fontWeight,
    this.borderRadius,
    required this.controller,
    this.textDirection,
    required this.labelText,
    this.validator,
    this.onChanged,
    this.readOnly,
    this.validation,
    this.fillColor, this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      textDirection: textDirection ?? TextDirection.ltr,
      obscureText: obscureText ?? false,
      keyboardType: keyboardType ?? TextInputType.text,
      validator: validator,
      onChanged: onChanged,
      readOnly: readOnly ?? false,
      autovalidateMode: validation,
      onTap: onTap,
      decoration: InputDecoration(
        label: CustomSecondaryText(text: labelText,color: AppColors.labelTextColor),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        suffixIconConstraints: BoxConstraints(minHeight: 0, minWidth: 0),
        border:
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(100.r),
              borderSide: BorderSide(
                width: 1.r,
                color:AppColors.textFieldBorder,
              ),
            ),
        focusedBorder:
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(100.r),
              borderSide: BorderSide(
                width: 1.r,
                color:AppColors.textFieldBorder,
              ),
            ),
        enabledBorder:
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(100.r),
              borderSide: BorderSide(
                width: 1.r,
                color:AppColors.textFieldBorder,
              ),
            ),
        filled: true,
        fillColor:fillColor ?? AppColors.whiteColor,
        suffixIconColor: Color(0xFF94A3B8),
      ),
    );
  }
}