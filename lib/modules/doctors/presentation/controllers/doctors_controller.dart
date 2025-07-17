import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_project/modules/doctors/data/data_source/doctors_data_source.dart';
import '../../../../core/core_component/my_snackbar.dart';
import '../../data/model/doctors_model.dart';
import 'dart:html' as html;
import 'dart:typed_data';
import 'package:dio/dio.dart' as dio; // تأكد من أنك مستورد هذه الحزمة
import 'package:http_parser/http_parser.dart'; // لـ MediaType
class DoctorsController extends GetxController {

  Doctor? doctor;
  Uint8List? imageBytes;
  RxList<ShiftModel> shifts = <ShiftModel>[].obs;

  final daysOfWeek = [
    {'id': 1, 'name': 'الجمعة'},
    {'id': 2, 'name': 'السبت'},
    {'id': 3, 'name': 'الأحد'},
    {'id': 4, 'name': 'الاثنين'},
    {'id': 5, 'name': 'الثلاثاء'},
    {'id': 6, 'name': 'الأربعاء'},
    {'id': 7, 'name': 'الخميس'},
  ];
  void updateShiftsList() {
    final count = int.tryParse(shiftsCountCont.text) ?? 0;
    shifts.value = List.generate(
      count.clamp(0, 7),
          (index) => ShiftModel(),
    );
  }
  void pickImage() {
    html.FileUploadInputElement uploadInput = html.FileUploadInputElement();
    uploadInput.accept = 'image/*';
    uploadInput.click();

    uploadInput.onChange.listen((event) {
      final file = uploadInput.files!.first;
      final reader = html.FileReader();

      reader.readAsArrayBuffer(file);
      reader.onLoadEnd.listen((event) {
        imageBytes = reader.result as Uint8List;
        update();
      });
    });
  }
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
  final  shiftsCountCont = TextEditingController();

  List<Doctor>? data =[];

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
    required String? image,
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
    imageCont.text = image ?? "";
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
    try { final gen = genderCont.text == "ذكر" ? "male" : "female";
      // تحويل الصورة إلى MultipartFile
      final imageMultipart = imageBytes != null
          ? await dio.MultipartFile.fromBytes(
        imageBytes!,
        filename: 'doctor_image.jpg',
        contentType: MediaType('image', 'jpeg'),
      )
          : null;

      // إنشاء الـ FormData
      final dio.FormData formData = dio.FormData.fromMap({
        "first_name": firstNameCont.text,
        "father_name": fatherNameCont.text,
        "last_name": lastNameCont.text,
        "birth_date": birthDateCont.text,
        "gender": gen,
        "specialty_id":3,
        "national_number": nationalNumberCont.text,
        "address": addressCont.text,
        "phone": phoneCont.text,
        "email": emailCont.text,
        "password": passwordCont.text,
        "password_confirmation": confirmPasswordCont.text,
        "license_number": licenseNumberCont.text,
        "experience_years": experienceYearsCont.text,
        "meet_cost": meetCostCont.text,
        "bio": bioCont.text,
        if (imageMultipart != null) "image": imageMultipart,
      });

      // إضافة المناوبات إلى الـ FormData بصيغة shifts[0][day_id] ...
      for (int i = 0; i < shifts.length; i++) {
        formData.fields.addAll([
          MapEntry("shifts[$i][day_id]", shifts[i].dayId.toString()),
          MapEntry("shifts[$i][from]", shifts[i].from.toString()),
          MapEntry("shifts[$i][to]", shifts[i].to.toString()),
        ]);
      }

      // إرسال البيانات
      await DoctorsDataSource.storeDoctor(formData!);
      MySnackBar.show(message: "تمت الإضافة بنجاح", color: Colors.green);
      Get.back();
    } catch (e) {
      print("Error: $e");
      MySnackBar.show(message: "فشل الإضافة: $e", color: Colors.red);
    }
  }

  /*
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
*/

  bool isLoadingDel = false;
  Future<void> deleteDoctor(int id) async {
    isLoadingDel = true;
    update();
    await DoctorsDataSource.deleteDoctor(id: id);
    isLoadingDel = false;
    update();
    Get.back();
    doctors();
    update();
  }

  void clearAllFields() {
    firstNameCont.clear();
    fatherNameCont.clear();
    lastNameCont.clear();
    birthDateCont.clear();
    nationalNumberCont.clear();
    addressCont.clear();
    phoneCont.clear();
    emailCont.clear();
    passwordCont.clear();
    confirmPasswordCont.clear();
    genderCont.clear();
    licenseNumberCont.clear();
    experienceYearsCont.clear();
    meetCostCont.clear();
    imageCont.clear();
    bioCont.clear();
  }
    @override
    void onInit() {
      super.onInit();
    }
  }
