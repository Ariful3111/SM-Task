import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_task/core/constants/app_colors.dart';
import 'package:sm_task/features/location_access/controller/location_access_controller.dart';
import 'package:sm_task/features/location_access/widgets/language_selected_button.dart';
import 'package:sm_task/features/location_access/widgets/language_unselected_button.dart';
import 'package:sm_task/shared/widgets/custom_container.dart';
import 'package:sm_task/shared/widgets/custom_primary_text.dart';
import 'package:sm_task/shared/widgets/custom_secondary_text.dart';

class LanguageView extends StatelessWidget {
  const LanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    LocationAccessController locationAccessController = Get.find();
    return CustomContainer(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20.h),
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back_ios_new_outlined, size: 20.sp),
          ),
          SizedBox(height: 22.h),
          CustomPrimaryText(text: 'What is Your Mother Language'),
          SizedBox(height: 10.h),
          CustomSecondaryText(
            text: 'Discover what is a podcast description and podcast summary.',
          ),
          SizedBox(height: 24.h),
          ...List.generate(locationAccessController.languageList.length, (
            index,
          ) {
            return Obx(() {
              final isSelected =
                  locationAccessController.selectedLan.value == index;
              final list = locationAccessController.languageList[index];
              return GestureDetector(
                onTap: () {
                  locationAccessController.selectedLan.value = index;
                },
                child: Container(
                  height: 61.h,
                  width: MediaQuery.widthOf(context),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.whiteColor
                        : Color(0xFFFAFAFA),
                    borderRadius: BorderRadius.circular(13.76.r),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              offset: Offset(0, 40.13),
                              blurRadius: 68.8,
                              color: Colors.black.withValues(alpha: 0.08),
                            ),
                          ]
                        : null,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            list['country'],
                            height: 32.h,
                            width: 32.w,
                          ),
                          SizedBox(width: 12.w),
                          CustomPrimaryText(
                            text: list['name'],
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF1C1C1E),
                          ),
                        ],
                      ),
                      isSelected? LanguageSelectedButton():LanguageUnselectedButton(),
                    ],
                  ),
                ),
              );
            });
          }),
        ],
      ),
    );
  }
}
