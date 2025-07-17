import 'package:get/get.dart';
import 'package:web_project/modules/patients/presentation/controllers/patients/patients_controller.dart';

class PatientsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PatientsController());
  }
}
