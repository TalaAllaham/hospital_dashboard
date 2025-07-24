import 'package:get/get.dart';
import 'diseases_controller.dart';

class DiseasesBinding extends Bindings {

  @override
  void dependencies() {
    Get.lazyPut(() => DiseasesController());
  }
}