import 'package:get/get.dart';
import 'package:sm_task/features/location_access/controller/location_access_controller.dart';

class LocationAccessBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LocationAccessController());
  }
}
