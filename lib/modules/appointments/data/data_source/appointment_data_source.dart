import 'package:get/get.dart';
import 'package:web_project/core/core_component/my_snackbar.dart';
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

  static Future<bool> storeAppointment(Map<String,dynamic> appointmentData) async {
   final response = await apiHelper.sendRequest(context: Get.context!,
        endPoint: ConstApi.storeAppointment,
        method: RequestType.post,
        body: appointmentData
    );
    if( response !=null){
      MySnackBar.show(message: "تمت العملية بنجاح !");
      Get.back();
      return true;
    }
    return false;
  }

  static Future<bool> updateAppointment(int id,Map<String,dynamic> appointmentData) async {
    final response =  await apiHelper.sendRequest(context: Get.context!,
        endPoint: ConstApi.updateAppointment(id),
        method: RequestType.put,
        body: appointmentData
    );
    if( response !=null){
      MySnackBar.show(message: "تمت العملية بنجاح !");
      Get.back();
      return true;
    }
    return false;
  }


  static Future<void> deleteAppointment({required int id}) async =>
      await apiHelper.sendRequest(
          context: Get.context!,
          endPoint: ConstApi.deleteAppointment(id),
          method: RequestType.delete
      );

}
