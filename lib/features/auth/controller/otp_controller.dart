import 'dart:async';

import 'package:get/get.dart';

class OtpController extends GetxController {
  RxInt seconds = 60.obs;
  Timer? timer;

  void startTimer() {
    timer?.cancel();
    seconds.value = 60;
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (seconds.value > 0) {
        seconds.value--;
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void onInit() {
    startTimer();
    super.onInit();
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }
}
