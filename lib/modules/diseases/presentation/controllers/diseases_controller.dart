import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/core_component/app_toast.dart';
import '../../data/diseases_data_source.dart';
import '../../data/diseases_model.dart';

class DiseasesController extends GetxController {

  Diseases? disease;

  final formKey = GlobalKey<FormState>();
  final neededAmountCont = TextEditingController();
  final donationStatusCont = TextEditingController();
  final isShownCont = TextEditingController();

  List<Diseases>? data =[];

  void initData({
    required String neededAmount,
    required String donationStatus,
    required String isShown,
   }) {
    neededAmountCont.text = neededAmount;
    donationStatusCont.text = donationStatus;
    isShownCont.text = isShown;
  }

  bool isLoadingDisease = false;

  Future<void> diseases() async {
    isLoadingDisease= true;
    update();
    data = await DiseasesDataSource.getAllDiseases();
    isLoadingDisease = false;
    update();
  }

  Future<void> diseaseInfo(int id) async {
    isLoadingDisease = true;
    update();
    var response = await DiseasesDataSource.getDiseaseInfo(disease!.id!);
    isLoadingDisease = false;
    update();
  }

  bool isLoadingDisease2 = false ;

  Future<void> diseaseUpdate(int id) async {
    final shown = isShownCont.text == "نعم" ? true : false;
    final data = {
      "needed_amount" : neededAmountCont.text,
      "donation_status" : donationStatusCont.text,
      "is_shown" : shown
    };
    isLoadingDisease2 = true;
    update();
    try {
      await DiseasesDataSource.updateDisease(disease!.id!, data);
      diseases();
      isLoadingDisease2 = false;
      update();
    } catch (e) {
      AppToast.showToast(message: "حدث خطأ أثناء التعديل: $e");
    }
  }

  bool isLoadingDel = false;
  Future<void> deleteDisease(int id) async {
    isLoadingDel = true;
    update();
    await DiseasesDataSource.deleteDisease(id: id);
    isLoadingDel = false;
    update();
    diseases();
    update();
  }

  @override
  void onInit() {
    super.onInit();
  }
}
