import 'package:get/get.dart';
import 'package:web_project/core/const/const_api.dart';
import 'package:web_project/core/core_component/my_snackbar.dart';
import 'package:web_project/core/network/api_helper.dart';
import '../../../../core/network/api_enum.dart';
import '../model/doctors_model.dart';
import 'package:dio/dio.dart' as dio;

class DoctorsDataSource {
  static ApiHelper apiHelper = ApiHelper();

  static Future<List<Doctor>> getAllDoctors() async {
    var response = await apiHelper.sendRequest(
      context: Get.context!,
      endPoint: ConstApi.doctors,
      method: RequestType.get,
    );
    List data = response['data'];
    List<Doctor> doctors = data.map((e) => Doctor.fromJson(e)).toList();
    return doctors;
  }

  static Future<Doctor> getDoctorInfo(int id) async {
    var response = await apiHelper.sendRequest(
      context: Get.context!,
      endPoint: ConstApi.doctorInfo(id),
      method: RequestType.get,
    );
    var data = response['data'];
    Doctor doctor = Doctor.fromJson(data);
    return doctor;
  }

  static Future<bool> storeDoctor(dio.FormData formData) async {
    final respo = await apiHelper.sendRequest(
      context: Get.context!,
      endPoint: ConstApi.storeDoctor,
      method: RequestType.post,
      body2: formData,
      headers: {
        'Content-Type': 'multipart/form-data',
      },
      isFormData: true,
    );
    if (respo != null) {
      Get.back();
      MySnackBar.show(message: "تم إضافة الطبيب بنجاح !");
      return true;
    }
    return false;
  }

  static Future<bool> updateDoctor(int id, dio.FormData formData) async {
    final respo = await apiHelper.sendRequest(
      context: Get.context!,
      endPoint: ConstApi.updateDoctor(id),
      method: RequestType.put,
      body2: formData,
      requiresAuth: true,
      headers: {
        "_method": "PUT",
        'Content-Type': 'multipart/form-data',
      },
      isFormData: true,
    );
    if (respo != null) {
      Get.back();
      MySnackBar.show(message: "تم تعديل معلومات الطبيب بنجاح !");
      return true;
    }
    return false;
  }

  static Future<void> deleteDoctor({required int id}) async {
    await apiHelper.sendRequest(
      context: Get.context!,
      endPoint: ConstApi.deleteDoctor(id),
      method: RequestType.delete,
    );
  }
}