import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_project/core/const/const_api.dart';
import 'package:web_project/core/network/api_helper.dart';
import '../../../../core/core_component/my_snackbar.dart';
import '../../../../core/network/api_enum.dart';
import '../model/doctors_model.dart';
import 'package:dio/dio.dart' as dio;
class DoctorsDataSource {

 static ApiHelper apiHelper = ApiHelper();

  static Future<List<Doctor>> getAllDoctors() async {
    var response = await apiHelper.sendRequest(context: Get.context!,
    endPoint: ConstApi.doctors,
      method: RequestType.get,
    );
    List data = response['data'];
    List<Doctor> doctors = data.map((e) => Doctor.fromJson(e)).toList();
    return doctors;
  }


 static Future<Doctor> getDoctorInfo(int id) async {
   var  response = await apiHelper.sendRequest(
       context: Get.context!,
       endPoint: ConstApi.doctorInfo(id),
       method: RequestType.get
   );
   var data = response['data'];
   var doctor = data.map((e) => Doctor.fromJson(e));
   return doctor;
 }


 static Future<void> storeDoctor(dio.FormData formData) async {
 final respo=  await apiHelper.sendRequest(context: Get.context!,
       endPoint: ConstApi.storeDoctor,
       method: RequestType.post,
       body2: formData,
     headers: {

       'Content-Type': 'multipart/form-data',
     },
     isFormData: true,
   );
if(respo!=null){
  MySnackBar.show(message: "تمت الإضافة بنجاح", color: Colors.green);
}
 }

 static Future<void> updateDoctor(int id,Map<String,dynamic> doctorData) async {
   await apiHelper.sendRequest(context: Get.context!,
       endPoint: ConstApi.updateDoctor(id),
       method: RequestType.put,
       body: doctorData
   );
   //log(response.data.length.toString());
   //log(jsonEncode(response.data));
 }


 static Future<void> deleteDoctor({required int id}) async =>
  await apiHelper.sendRequest(
       context: Get.context!,
       endPoint: ConstApi.deleteDoctor(id),
       method: RequestType.delete
   );
  }
