import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sm_task/shared/extensions/validators/password_level_validator.dart';

class SignUpController extends GetxController {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  RxBool isShow = false.obs;
  var level = PasswordLevel.weak.obs;
}
