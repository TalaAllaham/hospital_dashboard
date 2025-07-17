import 'package:get/get.dart';
import 'donors_controllers.dart';

class DonorsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DonorsController());
  }
}
