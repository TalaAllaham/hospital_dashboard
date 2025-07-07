import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_project/modules/doctors/data/data_source/doctors_data_source.dart';
import '../../../../core/core_component/my_snackbar.dart';
import '../../data/model/doctors_model.dart';

class DoctorsController extends GetxController {

  final Doctor? doctor;
  DoctorsController(this.doctor);

  final firstNameCont = TextEditingController();
  final fatherNameCont = TextEditingController();
  final lastNameCont = TextEditingController();
  final genderCont = TextEditingController();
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

  List<Doctor>? data;

  void initData({
    required String firstName,
    required String fatherName,
    required String lastName,
    required String gender,
    required String birthDate,
    required String nationalNumber,
    required String address,
    required String phone,
    required String email,
    required String licenseNumber,
    required String experienceYears,
    required String meetCost,
    //required String image,
    required String bio,
  }) {
    firstNameCont.text = firstName;
    fatherNameCont.text = fatherName;
    lastNameCont.text = lastName;
    birthDateCont.text = birthDate;
    genderCont.text = gender;
    nationalNumberCont.text = nationalNumber;
    addressCont.text = address ;
    phoneCont.text = phone;
    emailCont.text = email;
    licenseNumberCont.text = licenseNumber;
    experienceYearsCont.text = experienceYears;
    meetCostCont.text = meetCost;
    //imageCont.text = image;
    bioCont.text = bio;
    }


  bool isLoadingDoctor = false;

  Future<void> doctors() async {
    isLoadingDoctor = true;
    update();
    data = await DoctorsDataSource.getAllDoctors();
    isLoadingDoctor = false;
    update();
  }

  Future<void> doctorInfo(int id) async {
    isLoadingDoctor = true;
    update();
    await DoctorsDataSource.getDoctorInfo(doctor!.id);
    isLoadingDoctor = false;
    update();
  }


  bool isLoadingDoctor2 = false ;

  Future<void> doctorUpdate(int id) async {
    final gen = genderCont.text == "ذكر" ? "male" : "female";
    final data = {
      "first_name": firstNameCont.text,
      "father_name": fatherNameCont.text,
      "last_name": lastNameCont.text,
      "birth_date": birthDateCont.text,
      "gender": gen,
      "national_number": nationalNumberCont.text,
      "address": addressCont.text,
      "phone": phoneCont.text,
      "email": emailCont.text,
      "license_number" : licenseNumberCont.text,
      "experience_years" : experienceYearsCont.text,
      "meet_cost" : meetCostCont.text,
      "bio" : bioCont.text,
      "image" : imageCont.text
    };
    isLoadingDoctor2 = true;
    update();
    await DoctorsDataSource.updateDoctor(doctor!.id,data);
    isLoadingDoctor2 = false;
    update();
  }


  Future<void> storeDoctor() async {
    final data = {
      "first_name" : firstNameCont.text,
      "father_name" : fatherNameCont.text,
      "last_name": lastNameCont.text,
      "birth_date": birthDateCont.text,
      "gender": genderCont.text,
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
      await DoctorsDataSource.storeDoctor(data);
      MySnackBar.show(message: "تمت الإضافة بنجاح", color: Colors.green);
      Get.back();
    }
    catch (e) {
      print("Error: $e");
      MySnackBar.show(message: " فشل الإضافة: $e", color: Colors.red);
    }
  }


  Future<void> deleteDoctor(int id) async {
    await DoctorsDataSource.deleteDoctor(id: id);
    Get.back();
    doctors();
    update();
  }

    @override
    void onInit() {
      super.onInit();
      doctors();
    }
  }
