import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_project/core/core_component/app_toast.dart';
import 'package:web_project/core/network/api_helper.dart';
import '../../../../core/const/const_api.dart';
import '../../../../core/network/api_enum.dart';
import '../model/patient_model.dart';

class PatientsDataSource {

  static ApiHelper apiHelper = ApiHelper();

  static Future<List<Patient>> getAllPatients() async {
    var response = await apiHelper.sendRequest(
        context: Get.context!,
        endPoint: ConstApi.patients,
        method: RequestType.get
    );
    List<dynamic> data = response['data'];
    List<Patient> patients = data.map((e) => Patient.fromJson(e)).toList();
    return patients;
  }

  static Future<Patient> getPatientInfo(int id) async {
    var response = await apiHelper.sendRequest(
        context: Get.context!,
        endPoint: ConstApi.patientInfo(id),
        method: RequestType.get

    );
    var data = response['data'];
    var patient = data.map((e) => Patient.fromJson(e));
    return patient;
  }

  static Future<bool> storePatient(Map<String, dynamic> patientData) async {
    var response = await apiHelper.sendRequest(context: Get.context!,
        endPoint: ConstApi.storePatient,
        method: RequestType.post,
        body: patientData
    );
    if (response != null) {
      AppToast.showToast(message: "تمت إضافة المريض بنجاح");
      Get.back();
      return true;
    }
    return false;
  }

  static Future<bool> updatePatient(int id,
      Map<String, dynamic> patientData) async {
    final response = await apiHelper.sendRequest(context: Get.context!,
        endPoint: ConstApi.updatePatient(id),
        method: RequestType.put,
        body: patientData
    );
    if (response != null) {
      AppToast.showToast(message: "تم تعديل المريض بنجاح");
      Get.back();
      return true;
    }
    return false;
  }

  static Future<bool> deletePatient({required int id}) async {
    var response = await apiHelper.sendRequest(
      context: Get.context!,
      endPoint: ConstApi.deletePatient(id),
      method: RequestType.delete,
    );
    if (response != null) {
      AppToast.showToast(message: "تم حذف المريض بنجاح");
      Get.back();
      return true;
    }
    return false;
  }
}
