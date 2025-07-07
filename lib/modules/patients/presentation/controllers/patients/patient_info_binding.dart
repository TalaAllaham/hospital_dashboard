import 'package:get/get.dart';
import 'package:web_project/modules/patients/presentation/controllers/patients/patients_controller.dart';

class PatientInfoBinding extends Bindings {

  @override
  void dependencies() {
    Get.put(PatientsController(Get.arguments));
  }
}