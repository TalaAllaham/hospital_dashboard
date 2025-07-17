import 'package:get/get.dart';
import '../../data/data_source/appointment_data_source.dart';
import '../../data/model/appointment_model.dart';

class AppointmentController extends GetxController {

  List<Appointments>? data =[];

  bool isLoading = false;

  Future<void> appointments() async {
    isLoading = true;
    update();
    data = await AppointmentDataSource.getAllAppointments();
    isLoading = false;
    update();
  }

  bool isLoadingDel = false;
  Future<void> deleteAppointment(int id) async {
    isLoadingDel = true;
    update();
    await AppointmentDataSource.deleteAppointment(id: id);
    isLoadingDel = false;
    update();
    Get.back();
    appointments();
    update();
  }

  @override
  void onInit() {
    super.onInit();
  }
}
