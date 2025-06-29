import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/base_controllers/load_data_controller.dart';
import '../../../../core/core_component/my_snackbar.dart';
import '../../data/data_source/doctors_data_source.dart';
import '../../data/model/doctors_model.dart';

class DoctorsController extends GetxController {

  final firstNameCont = TextEditingController();
  final fatherNameCont = TextEditingController();
  final lastNameCont = TextEditingController();
  final birthDateCont = TextEditingController();
  final nationalNumberCont = TextEditingController();
  final addressCont = TextEditingController();
  final phoneCont = TextEditingController();
  final emailCont = TextEditingController();
  final passwordCont = TextEditingController();
  final confirmPasswordCont = TextEditingController();
  final licenseNumberCont = TextEditingController();
  final  experienceYearsCont = TextEditingController();
  final  meetCostCont = TextEditingController();
  final  imageCont = TextEditingController();
  final  bioCont = TextEditingController();
  final gender = ''.obs;
  List<Doctor>? data;

  // @override
  // Future<List<Doctor>> apiCall() =>
  //     DoctorsDataSource.getAllDoctors();

  Future<void> storePatient() async {
    final data = {
      "first_name" : firstNameCont.text,
      "father_name" : fatherNameCont.text,
      "last_name": lastNameCont.text,
      "birth_date": birthDateCont.text,
      "gender": gender.value,
      "national_number": nationalNumberCont.text,
      "address": addressCont.text,
      "phone": phoneCont.text,
      "email": emailCont.text,
      "password": passwordCont.text,
      "password_confirmation": confirmPasswordCont.text,
      "licenseNumber": licenseNumberCont.text,
      "experienceYears": experienceYearsCont.text,
      "meetCost": meetCostCont.text,
      "image": imageCont.text,
      "bio": bioCont.text,
    };

    try {
      // await DoctorsDataSource.storeDoctor(data);
      MySnackBar.show(message: "تمت الإضافة بنجاح", color: Colors.green);
      Get.back();
    }
    catch (e) {
      print("Error: $e");
      MySnackBar.show(message: " فشل الإضافة: $e", color: Colors.red);
    }
  }


  // Future<void> deleteDoctor(int id) =>
  //     // DoctorsDataSource.deleteDoctor(id: id);
  //
  //     //TODO :: message from back
  //

}