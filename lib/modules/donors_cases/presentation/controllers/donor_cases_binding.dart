import 'package:get/get.dart';
import 'donor_cases_controller.dart';

class DonorCasesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DonorCasesController());
  }
}
