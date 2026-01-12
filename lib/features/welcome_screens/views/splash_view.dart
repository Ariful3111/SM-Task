import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:sm_task/core/constants/app_colors.dart';
import 'package:sm_task/core/constants/icons_path.dart';
import 'package:sm_task/features/welcome_screens/controller/splash_controller.dart';
import 'package:sm_task/shared/widgets/custom_container.dart';
import 'package:sm_task/shared/widgets/custom_primary_text.dart';
import 'package:sm_task/shared/widgets/custom_secondary_text.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    SplashController splashController = Get.find();
    return CustomContainer(
      body: Column(
        children: [
          SizedBox(height: 140.h,),
          Image.asset(IconsPath.car, height: 124.h, width: 124.w),
          SizedBox(height: 16.h),
          CustomPrimaryText(text: 'Theory test in my language'),
          SizedBox(height: 8.h),
          CustomSecondaryText(
            text:
                'I must write the real test will be in English language and this app just helps you to understand the materials in your language',
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 252.h),
          SpinKitCircle(color: AppColors.primaryColor, size: 50.0.r,),
          SizedBox(height: 64.h),
        ],
      ),
    );
  }
}
