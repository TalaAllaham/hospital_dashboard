import 'package:get/get.dart';
import 'doctors_controller.dart';

class DoctorsInfoBinding extends Bindings {

  @override
  void dependencies() {
    Get.put(DoctorsController(Get.arguments));
  }
}