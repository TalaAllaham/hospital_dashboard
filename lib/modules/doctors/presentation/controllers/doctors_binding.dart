import 'package:get/get.dart';
import 'package:web_project/modules/patients/presentation/controllers/patients/patients_controller.dart';

import 'doctors_controller.dart';

class DoctorsBinding extends Bindings {

  @override
  void dependencies() {
    Get.put(DoctorsController(null));
  }
}