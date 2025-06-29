import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_project/core/core_component/my_snackbar.dart';
import '../../../data/data_source/patients_data_source.dart';
import '../../../data/model/patient_model.dart';

class PatientsController extends GetxController {

  final TextEditingController firstNameCont = TextEditingController();
  final  fatherNameCont = TextEditingController();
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

  final gender = TextEditingController();
  final socialStatus = TextEditingController();
  final  smoker = TextEditingController();
  final bloodType = TextEditingController();
  final  pregnant = TextEditingController();
  final geneticDisease = TextEditingController();
  final chronicDisease = TextEditingController();
  final allergy = TextEditingController();
  final surgeries = TextEditingController();
  final medications = TextEditingController();
  final statue = TextEditingController();

List<Patient>? data;
  void initData({
    required String firstName,
    required String fatherName
  }) {
    firstNameCont.text = firstName;
  }
bool isLoadingPattion=false;
 Future<void> getAllPattion() async {
   isLoadingPattion=true;
   update();
data= await  PatientsDataSource.getAllPatients();
   isLoadingPattion=false;
   update();
 }


  bool isLoading=false;


bool check(){
  if(gender.text.isEmpty) return false;
  return true;
}
  Future<void> storePatient() async {
    final  smokerbool=smoker.text=="نعم"?0:1;
    final  pregnantbool=pregnant.text=="نعم"?0:1;
    final gen=gender.text=="ذكر"?"male":"female";
    print("${smokerbool}");
    print("${pregnantbool}");
    print("${bloodType.text}");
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
      "smoker": smokerbool,
      "blood_type": bloodType.text,
      "pregnant": pregnantbool,
      "genetic_diseases": geneticDisease.text,
      "chronic_diseases": chronicDisease.text,
      "drug_allergy": allergy.text,
      "last_operations": surgeries.text,
      "present_medicines": medications.text,
      "status": statue.text,
      "social_status": socialStatus.text,
    };

    try {
      await PatientsDataSource.storePatient(data);
      MySnackBar.show(message: "تمت الإضافة بنجاح", color: Colors.green);
// final LoadDataController loadDataController=Get.find();


    }
    catch (e) {
      print("Error: $e");
      MySnackBar.show(message: " فشل الإضافة: $e", color: Colors.red);
    }
  }

  Future<void> deletePatient(int id) async {
    PatientsDataSource.deletePatient(id: id);
    Get.back();
   ;
  }

    //TODO :: message from back


  }
