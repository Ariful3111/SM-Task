import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPasswordController extends GetxController{
  TextEditingController confirmController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  RxBool isShow = false.obs;
  RxBool isConfirmShow = false.obs;
} 