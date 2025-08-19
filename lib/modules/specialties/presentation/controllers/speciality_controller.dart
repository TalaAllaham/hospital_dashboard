import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_project/core/core_component/my_snackbar.dart';
import 'package:web_project/modules/specialties/data/data_source/speciality_data_source.dart';
import 'package:web_project/modules/specialties/data/model/speciality_model.dart';

class SpecialityController extends GetxController {

  final formKey = GlobalKey<FormState>();

  SpecialityModel? speciality;

  final nameCont = TextEditingController();

  List<SpecialityModel>? data = [];

  bool isLoadingSpec = false;

  Future<void> specialities() async {
    isLoadingSpec = true;
    update();
    data = await SpecialityDataSource.getAllSpecialities();
    isLoadingSpec = false;
    update();
  }

  bool isLoadingSpec2 = false;

  Future<void> specialityUpdate(int id) async {
    final data = {
      "name": nameCont.text
    };
    isLoadingSpec2 = true;
    update();
    await SpecialityDataSource.updateSpeciality(id,data);
    isLoadingSpec2 = false;
    update();
    Get.back();
    specialities();
    update();
  }


  Future<void> storeSpeciality() async {
    final data = {
      "name": nameCont.text,
    };
    isLoadingSpec2=true;
    update();
      await SpecialityDataSource.storeSpeciality(data);
      isLoadingSpec2=false;
      update();
      update();
      Get.back();
      specialities();
      update();
  }


  bool isLoadingDel = false;

  Future<void> deleteSpeciality(int id) async {
    isLoadingDel = true;
    update();
    await SpecialityDataSource.deleteSpeciality(id: id);
    isLoadingDel = false;
    update();
    Get.back();
    MySnackBar.show(message: "تم حذف الاختصاص بنجاح !");
    specialities();
    update();
  }

  void initData({
    required String name,
  }) {
    nameCont.text = name;
  }

  void clearAllFields() {
    nameCont.clear();
  }
}