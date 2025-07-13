import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_project/core/core_component/my_snackbar.dart';
import '../../../data/data_source/patients_data_source.dart';
import '../../../data/model/patient_model.dart';

class PatientsController extends GetxController {

    Patient? patient;


  final TextEditingController firstNameCont = TextEditingController();
  final fatherNameCont = TextEditingController();
  final lastNameCont = TextEditingController();
  final birthDateCont = TextEditingController();
  final nationalNumberCont = TextEditingController();
  final addressCont = TextEditingController();
  final phoneCont = TextEditingController();
  final emailCont = TextEditingController();
  final passwordCont = TextEditingController();
  final confirmPasswordCont = TextEditingController();
  final emergencyNumberCont = TextEditingController();
  final insuranceCompanyCont = TextEditingController();
  final insuranceNumberCont = TextEditingController();
  final genderCont = TextEditingController();
  final socialStatusCont = TextEditingController();
  final smokerCont = TextEditingController();
  final bloodTypeCont = TextEditingController();
  final pregnantCont = TextEditingController();
  final geneticDiseaseCont = TextEditingController();
  final chronicDiseaseCont = TextEditingController();
  final drugAllergyCont = TextEditingController();
  final lastOperationsCont = TextEditingController();
  final presentMedicinesCont = TextEditingController();
  final statueCont = TextEditingController();

  List<Patient>? data;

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
     required String socialStatus,
     required String emergencyNum,
     required String insuranceCompany,
     required String insuranceNum,
     required String smoker,
     required String pregnant,
     required String bloodType,
     required String geneticDiseases,
     required String chronicDiseases,
     required String drugAllergy,
     required String lastOperations,
     required String presentMedicines,
     required String status,
  }) {
     final smokerData=smoker=="1"?"نعم":"لا";
     final pregnantBool = pregnant ==  0? "نعم" :"لا" ;
     final gen = gender == "male" ?  "ذكر": "أنثى";
    firstNameCont.text = firstName;
    fatherNameCont.text = fatherName;
    lastNameCont.text = lastName;
    birthDateCont.text = birthDate;
    genderCont.text = gen;
    nationalNumberCont.text = nationalNumber;
    addressCont.text = address ;
    phoneCont.text = phone;
    emailCont.text = email;
    passwordCont.text = "" ;
    confirmPasswordCont.text = "" ;
    emergencyNumberCont.text = emergencyNum ;
    insuranceCompanyCont.text = insuranceCompany ;
    insuranceNumberCont.text = insuranceNum ;
    smokerCont.text = smokerData;
    bloodTypeCont.text = bloodType ;
    pregnantCont.text = pregnantBool;
    geneticDiseaseCont.text = geneticDiseases;
    chronicDiseaseCont.text = chronicDiseases ;
    drugAllergyCont.text = drugAllergy ;
    lastOperationsCont.text = lastOperations ;
    presentMedicinesCont.text = presentMedicines;
    statueCont.text = status;
    socialStatusCont.text = socialStatus;
  }

  bool isLoadingPatient = false;

  Future<void> patients() async {
    isLoadingPatient = true;
    update();
    data = await PatientsDataSource.getAllPatients();
    isLoadingPatient = false;
    update();
  }

  Future<void> patientInfo(int id) async {
    isLoadingPatient = true;
    update();
    await PatientsDataSource.getPatientInfo(patient!.id);
    isLoadingPatient = false;
    update();
  }

  bool isLoadingPatient2 = false ;

  Future<void> patientUpdate(int id) async {
    final smokerBool = smokerCont.text == "نعم" ? 0 : 1;
    final pregnantBool = pregnantCont.text == "نعم" ? 0 : 1;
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
      "password": passwordCont.text,
      "password_confirmation": confirmPasswordCont.text,
      "emergency_num": emergencyNumberCont.text,
      "insurance_company": insuranceCompanyCont.text,
      "insurance_num": insuranceNumberCont.text,
      "smoker": smokerBool,
      "blood_type": bloodTypeCont.text,
      "pregnant": pregnantBool,
      "genetic_diseases": geneticDiseaseCont.text,
      "chronic_diseases": chronicDiseaseCont.text,
      "drug_allergy":  drugAllergyCont.text,
      "last_operations": lastOperationsCont.text,
      "present_medicines": presentMedicinesCont.text,
      "status": statueCont.text,
      "social_status": socialStatusCont.text,
    };
      isLoadingPatient2 = true;
      update();
      await PatientsDataSource.updatePatient(patient!.id,data);
      isLoadingPatient2 = false;
      update();
  }

  bool isLoading = false;


  bool check() {
    if (genderCont.text.isEmpty) return false;
    return true;
  }

  Future<void> storePatient() async {
    final smokerBool = smokerCont.text == "نعم" ? 0 : 1;
    final pregnantBool = pregnantCont.text == "نعم" ? 0 : 1;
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
      "password": passwordCont.text,
      "password_confirmation": confirmPasswordCont.text,
      "emergency_num": emergencyNumberCont.text,
      "insurance_company": insuranceCompanyCont.text,
      "insurance_num": insuranceNumberCont.text,
      "smoker": smokerBool,
      "blood_type": bloodTypeCont.text,
      "pregnant": pregnantBool,
      "genetic_diseases": geneticDiseaseCont.text,
      "chronic_diseases": chronicDiseaseCont.text,
      "drug_allergy": drugAllergyCont.text,
      "last_operations": lastOperationsCont.text,
      "present_medicines": presentMedicinesCont.text,
      "status": statueCont.text,
      "social_status": socialStatusCont.text,
    };
    try {
      isLoading = true;
      update();
      await PatientsDataSource.storePatient(data);
      isLoading = false;
      update();
      MySnackBar.show(message: "تمت الإضافة بنجاح", color: Colors.green);
      Get.back();
      update();
    }
    catch (e) {
      print("Error: $e");
      MySnackBar.show(message: " فشل الإضافة: $e", color: Colors.red);
    }
  }
  bool isLoadingDel = false;
  Future<void> deletePatient(int id) async {
    isLoadingDel = true ;
    update();
    await PatientsDataSource.deletePatient(id: id);
    isLoadingDel = false ;
    update();
    Get.back();
    patients();
    update();
  }

  @override
  void onInit() {
    super.onInit();
  }

    // @override
    // void onClose() {
    //   firstNameCont.clear();
    //   fatherNameCont.clear();
    //   lastNameCont.clear();
    //   birthDateCont.clear();
    //   nationalNumberCont.clear();
    //   addressCont.clear();
    //   phoneCont.clear();
    //   emailCont.clear();
    //   passwordCont.clear();
    //   confirmPasswordCont.clear();
    //   emergencyNumberCont.clear();
    //   insuranceCompanyCont.clear();
    //   insuranceNumberCont.clear();
    //   genderCont.clear();
    //   socialStatusCont.clear();
    //   smokerCont.clear();
    //   bloodTypeCont.clear();
    //   pregnantCont.clear();
    //   geneticDiseaseCont.clear();
    //   chronicDiseaseCont.clear();
    //   drugAllergyCont.clear();
    //   lastOperationsCont.clear();
    //   presentMedicinesCont.clear();
    //   statueCont.clear();
    //   super.onClose();
    // }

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
      emergencyNumberCont.clear();
      insuranceCompanyCont.clear();
      insuranceNumberCont.clear();
      genderCont.clear();
      socialStatusCont.clear();
      smokerCont.clear();
      bloodTypeCont.clear();
      pregnantCont.clear();
      geneticDiseaseCont.clear();
      chronicDiseaseCont.clear();
      drugAllergyCont.clear();
      lastOperationsCont.clear();
      presentMedicinesCont.clear();
      statueCont.clear();
    }
}
