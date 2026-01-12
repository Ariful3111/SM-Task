import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_task/core/routes/app_routes.dart';
import 'package:sm_task/core/routes/routes.dart';
import 'package:sm_task/features/welcome_screens/bindings/welcome_bindings.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      builder: (context, child) {
        return GetMaterialApp(
          title: 'Flutter Demo',
          debugShowCheckedModeBanner: false,
          initialRoute: AppRoutes.splashView,
          initialBinding: WelcomeBindings(),
          getPages: appRoutes,
        );
      },
    );
  }
}