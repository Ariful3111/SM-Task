import 'package:get/get.dart';
import 'package:sm_task/core/constants/icons_path.dart';

class LocationAccessController extends GetxController {
  RxInt selectedLan = 0.obs;
  List languageList = [
    {'country': IconsPath.us, 'name': 'English (US)'},
    {'country': IconsPath.indo, 'name': 'Indonesia'},
    {'country': IconsPath.afg, 'name': 'Afghanistan'},
    {'country': IconsPath.alg, 'name': 'Algeria'},
    {'country': IconsPath.mala, 'name': 'Malaysia'},
    {'country': IconsPath.uae, 'name': 'Arabic'},
  ];
}
