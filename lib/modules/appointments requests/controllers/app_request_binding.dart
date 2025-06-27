import 'package:get/get.dart';
import 'package:web_project/modules/appointments%20requests/controllers/app_request_controller.dart';

class AppRequestBinding extends Bindings {

  @override
  void dependencies() {
    Get.put(AppRequestController());
  }
}