import 'package:get/get.dart';
import 'package:web_project/modules/appointments/presentation/controllers/appointment_controller.dart';

class AppointmentBinding extends Bindings {

  @override
  void dependencies() {
    Get.lazyPut(() => AppointmentController());
  }
}