import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_project/core/core_component/my_snackbar.dart';
import 'package:web_project/modules/doctors/data/data_source/doctors_data_source.dart';
import 'package:web_project/modules/specialties/data/data_source/speciality_data_source.dart';
import '../../../specialties/data/model/speciality_model.dart';
import '../../data/model/doctors_model.dart';
import 'package:dio/dio.dart' as dio;
class DoctorsController extends GetxController {

  final formKey = GlobalKey<FormState>();
  Doctor? doctor;
  List<SpecialityModel>? speciality;
  RxList<ShiftModel> shifts = <ShiftModel>[].obs;
  List<ShiftModel> shiftsB = [];
  String? selectedSpecialityId;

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

  List<DropdownMenuItem<String>> get specialityItems {
    return speciality?.map((s) {
      return DropdownMenuItem(
        value: s.id.toString(),
        child: Text(s.name),
      );
    }).toList() ?? [];
  }

  final firstNameCont = TextEditingController();
  final fatherNameCont = TextEditingController();
  final specialityCont = TextEditingController();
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
  final experienceYearsCont = TextEditingController();
  final meetCostCont = TextEditingController();
  final bioCont = TextEditingController();
  var shiftsCountCont = TextEditingController();

  List<Doctor>? data = [];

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
    required String bio,
    required String specialityName,
    required List<ShiftModel>? shiftsBack
  }) {
    firstNameCont.text = firstName;
    fatherNameCont.text = fatherName;
    lastNameCont.text = lastName;
    birthDateCont.text = birthDate;
    genderCont.text = gender;
    nationalNumberCont.text = nationalNumber;
    addressCont.text = address;
    phoneCont.text = phone;
    emailCont.text = email;
    licenseNumberCont.text = licenseNumber;
    experienceYearsCont.text = experienceYears;
    meetCostCont.text = meetCost;
    bioCont.text = bio;
    shifts.value = shiftsBack ?? [];
    shiftsCountCont.text = shifts.length.toString();
    update();
    specialityCont.text = specialityName;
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
    var response = await DoctorsDataSource.getDoctorInfo(id);
    isLoadingDoctor = false;
    shifts.value = response.shifts;
    update();
  }

  bool isLoadingDoctor2 = false;
  Future<void> doctorUpdate(int id) async {
    final gen = genderCont.text == "ذكر" ? "male" : "female";
    final data = {
      "first_name": firstNameCont.text,
      "father_name": fatherNameCont.text,
      "last_name": lastNameCont.text,
      "birth_date": birthDateCont.text,
      "gender": gen,
      "specialty_id": selectedSpecialityId ?? doctor!.specialtyId,
      "national_number": nationalNumberCont.text,
      "address": addressCont.text,
      "phone": phoneCont.text,
      "email": emailCont.text,
      "license_number": licenseNumberCont.text,
      "experience_years": experienceYearsCont.text,
      "meet_cost": meetCostCont.text,
      "bio": bioCont.text,
      "shifts": shifts.where((s) => s.dayId != null && s.from != null && s.to != null).map((s) => {
        "day_id": s.dayId,
        "from": s.from,
        "to": s.to,
      }).toList(),
    };

    isLoadingDoctor2 = true;
    update();
    await DoctorsDataSource.updateDoctor(id, data);
    isLoadingDoctor2 = false;
    update();
    doctors();
    update();
  }



  bool isloading = false;

  Future<void> storeDoctor() async {
    final gen = genderCont.text == "ذكر" ? "male" : "female";
    final dio.FormData formData = dio.FormData.fromMap({
      "first_name": firstNameCont.text,
      "father_name": fatherNameCont.text,
      "last_name": lastNameCont.text,
      "birth_date": birthDateCont.text,
      "gender": gen,
      "specialty_id": selectedSpecialityId,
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
    });
    for (int i = 0; i < shifts.length; i++) {
      if (shifts[i].dayId != null && shifts[i].from != null && shifts[i].to != null) {
        formData.fields.addAll([
          MapEntry("shifts[$i][day_id]", shifts[i].dayId.toString()),
          MapEntry("shifts[$i][from]", shifts[i].from.toString()),
          MapEntry("shifts[$i][to]", shifts[i].to.toString()),
        ]);
      }
    }
    isloading = true;
    update();
    bool success = await DoctorsDataSource.storeDoctor(formData!);
    if (success) doctors();
    isloading = false;
    update();
  }

  bool isLoadingDel = false;

  Future<void> deleteDoctor(int id) async {
    isLoadingDel = true;
    update();
    await DoctorsDataSource.deleteDoctor(id: id);
    isLoadingDel = false;
    update();
    Get.back();
    MySnackBar.show(message: "تم حذف الطبيب بنجاح !");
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
    bioCont.clear();
    shiftsCountCont.clear();
  }

  Future<void> GetData() async {
    final result = await SpecialityDataSource.getAllSpecialities();
    speciality = result;
    update();
  }



  @override
  void onInit() {
    super.onInit();
  }
}