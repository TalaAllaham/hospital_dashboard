import 'dart:convert';
import 'dart:developer';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:web_project/core/network/api_helper.dart';

import '../../../../core/const/const_api.dart';
import '../../../../core/network/api_enum.dart';
import '../../../../core/network/network_helper.dart';
import '../model/patient_model.dart';

class PatientsDataSource {
  static ApiHelper apiHelper =ApiHelper();
  static Future<List<Patient>> getAllPatients() async {
    var  response = await apiHelper.sendRequest(context: Get.context!,
      endPoint: ConstApi.patients,
      method: RequestType.get,);
    List<dynamic> data = response['data'];
    List<Patient> patients = data.map((e) => Patient.fromJson(e)).toList();
    //log(response.data.length.toString());
    //log(jsonEncode(response.data));
    return patients;
  }

  static Future<void> storePatient(Map<String,dynamic> patientData) async {
    await apiHelper.sendRequest(context: Get.context!,
        endPoint: ConstApi.storePatient,
        method: RequestType.get,
        body: patientData
    );
    //log(response.data.length.toString());
    //log(jsonEncode(response.data));
  }

  static Future<void> deletePatient({required int id}) async =>
      await apiHelper.sendRequest(
        context: Get.context!,
        endPoint:           ConstApi.deletePatient(id),
        method: RequestType.get,
      );
}



// static Future<ProductModel> getProductById(int id) async {
  //   var response = await NetworkHelper().get(ApiConst.product(id));
  //   var data = response.data['data'];
  //   return ProductModel.fromJson(data);
  // }

  // static Future<void> createProduct({
  //   required String name,
  //   required String description,
  //   required num price,
  //   required String image,
  // }) =>
  //     NetworkHelper().post(ApiConst.products, body: {
  //       "name": name,
  //       "description": description,
  //       "price": price,
  //     }, files: {
  //       "image": image
  //     });
