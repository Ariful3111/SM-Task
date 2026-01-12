import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_task/core/constants/app_colors.dart';
import 'package:sm_task/core/constants/icons_path.dart';
import 'package:sm_task/features/auth/controller/sign_up_controller.dart';
import 'package:sm_task/shared/extensions/validators/password_level_validator.dart';
import 'package:sm_task/shared/widgets/custom_primary_text.dart';
import 'package:sm_task/shared/widgets/custom_secondary_text.dart';

class PasswordLevelShow extends StatelessWidget {
  const PasswordLevelShow({super.key});

  @override
  Widget build(BuildContext context) {
    final SignUpController signUpController = Get.find();
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: List.generate(4, (index) {
                    final isActive = index < activeBars(signUpController.level.value);

                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: EdgeInsets.only(right: 8.w),
                      height: 3.h,
                      width: 50.w,
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColors.primaryColor
                            : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    );
                  }),
                ),
                CustomPrimaryText(
                  text: levelText(signUpController.level.value),
                  color: levelColor(signUpController.level.value),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
          SizedBox(height: 8.h,),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(signUpController.level.value==PasswordLevel.strong? IconsPath.check:IconsPath.close,height: 20.h,width: 20.w,),
              SizedBox(width: 8.w,),
              Expanded(
                child: CustomSecondaryText(text: 'At least 8 characters with a combination of letters and numbers',
                color:signUpController.level.value==PasswordLevel.strong? Color(0xFF23AA26):Colors.red,
                fontSize: 12.sp,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
