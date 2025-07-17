import 'package:get/get.dart';
import 'package:web_project/modules/consultations/presentation/controllers/consultations_controller.dart';

class ConsultationsBinding extends Bindings {

  @override
  void dependencies() {
    Get.lazyPut(()=>ConsultationsController());
  }
}