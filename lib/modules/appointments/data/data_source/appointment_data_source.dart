import 'package:get/get.dart';
import '../../../../core/const/const_api.dart';
import '../../../../core/network/api_enum.dart';
import '../../../../core/network/api_helper.dart';
import '../model/appointment_model.dart';

class AppointmentDataSource {
  static ApiHelper apiHelper = ApiHelper();

  static Future<List<Appointments>> getAllAppointments() async {
    var response = await apiHelper.sendRequest(context: Get.context!,
      endPoint: ConstApi.appointments,
      method: RequestType.get,
    );
    List data = response['data'];
    List<Appointments> appointments = data.map((e) => Appointments.fromJson(e)).toList();
    return appointments;
  }


  static Future<void> deleteAppointment({required int id}) async =>
      await apiHelper.sendRequest(
          context: Get.context!,
          endPoint: ConstApi.deleteAppointment(id),
          method: RequestType.delete
      );
}
