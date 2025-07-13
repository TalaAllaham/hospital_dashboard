import 'package:get/get.dart';

import 'app_request_controller.dart';

class AppRequestBinding extends Bindings {

  @override
  void dependencies() {
    Get.put(AppRequestController());
  }
}