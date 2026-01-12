import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_task/core/constants/icons_path.dart';
import 'package:sm_task/core/routes/app_routes.dart';
import 'package:sm_task/shared/widgets/custom_container.dart';
import 'package:sm_task/shared/widgets/custom_primary_button.dart';
import 'package:sm_task/shared/widgets/custom_primary_text.dart';
import 'package:sm_task/shared/widgets/custom_secondary_text.dart';

class LocationAccessView extends StatelessWidget {
  const LocationAccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(IconsPath.location, height: 120.h, width: 120.w),
          SizedBox(height: 28.h),
          CustomPrimaryText(text: 'Enable Location'),
          SizedBox(height: 8.h),
          CustomSecondaryText(
            text:
                'Kindly allow us to access your location to provide you with suggestions for nearby salons',
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24.h),

          CustomPrimaryButton(onTap: () {}, text: 'Enable'),
          SizedBox(height: 24.h),
          InkWell(
            onTap: () {
              Get.toNamed(AppRoutes.languageView);
            },
            child: CustomPrimaryText(
              text: 'Skip, Not Now',
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
