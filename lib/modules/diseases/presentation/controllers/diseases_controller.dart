import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/const/const_api.dart';
import '../../../../core/network/api_enum.dart';
import '../../../../core/network/api_helper.dart';
import '../../data/diseases_data_source.dart';
import '../../data/diseases_model.dart';

class DiseasesController extends GetxController {

  Diseases? disease;

  final formKey = GlobalKey<FormState>();
  final neededAmountCont = TextEditingController();
  final donationStatusCont = TextEditingController();
  final isShownCont = TextEditingController();

  List<Diseases> data = [];
  List<Diseases> completedDiseases = [];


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
    isLoadingDisease = true;
    update();
    data = await DiseasesDataSource.getAllDiseases();
    isLoadingDisease = false;
    update();
  }

  // Future<void> completeDiseases() async {
  //   ApiHelper apiHelper = ApiHelper();
  //   final response = await apiHelper.sendRequest(
  //       context: Get.context!,
  //       endPoint: ConstApi.diseases,
  //       method: RequestType.get
  //   );
  //   if (response.statusCode == 200) {
  //     List data1 = response.data;
  //     data1 = data1.map((e) => Diseases.fromJson(e)).toList();
  //     completedDiseases = data.where((d) => d.completed).toList();
  //   }
  // }

    bool isLoadingDisease2 = false;

  Future<void> diseaseUpdate(int id) async {
    final shown = isShownCont.text == "نعم" ? true : false;
    final data = {
      "needed_amount": neededAmountCont.text,
      "donation_status": donationStatusCont.text,
      "is_shown": shown
    };
    isLoadingDisease2 = true;
    update();
    await DiseasesDataSource.updateDisease(id, data);
    diseases();
    isLoadingDisease2 = false;
    update();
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