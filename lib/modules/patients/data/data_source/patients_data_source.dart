import 'dart:convert';
import 'dart:developer';
import '../../../../core/const/const_api.dart';
import '../../../../core/network/network_helper.dart';
import '../model/patient_model.dart';

class PatientsDataSource {
  static Future<List<Patient>> getAllPatients() async {
    var  response = await NetworkHelper().get(ConstApi.patients);
    List<dynamic> data = response.data['data'];
    List<Patient> patients = data.map((e) => Patient.fromJson(e)).toList();
    //log(response.data.length.toString());
    //log(jsonEncode(response.data));
    return patients;
  }

  static Future<void> storePatient(Map<String,dynamic> patientData) async {
    await NetworkHelper().post(ConstApi.storePatient,
        body: patientData
    );
    //log(response.data.length.toString());
    //log(jsonEncode(response.data));
  }

  static Future<void> deletePatient({required int id}) async =>
      await NetworkHelper().delete(
          ConstApi.deletePatient(id)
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
