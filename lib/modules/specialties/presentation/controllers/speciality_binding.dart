import 'package:get/get.dart';
import 'package:web_project/modules/specialties/presentation/controllers/speciality_controller.dart';

class SpecialityBinding extends Bindings {

  @override
  void dependencies() {
    Get.lazyPut(()=>SpecialityController());
  }
}