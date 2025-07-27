import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_project/modules/donors_cases/data/donor_cases_data_source.dart';
import '../../data/donor_cases_model.dart';


class DonorCasesController extends GetxController {

  DonorCase? donation;
  final formKey = GlobalKey<FormState>();

  final amountCont = TextEditingController();
  final statusCont = TextEditingController();

  List<DonorCase>? data =[];

  void initData({
    required int amount,
    required String status,
  }) {
    statusCont.text = status == "accepted" ? "مقبول" :
    statusCont.text = status == "rejected" ? "مرفوض" : "في الإنتظار";
    amountCont.text = amount.toString();
  }

  bool isLoadingDonation = false;

  Future<void> donations() async {
    isLoadingDonation = true;
    update();
    data = await DonorCasesDataSource.getAllDonorCases();
    isLoadingDonation = false;
    update();
  }

  // Future<void> donationInfo(int id) async {
  //   isLoadingDonation = true;
  //   update();
  //   await DonorCasesDataSource.getDonorCaseInfo(donation!.id!);
  //   isLoadingDonation = false;
  //   update();
  // }

  bool isAccepting = false;
  Future<void> accept(int id) async {
    final data = {
      "amount" : amountCont.text
    };
    isAccepting = true;
    update();
    await DonorCasesDataSource.acceptDonation(id,data);
    isAccepting = false;
    update();
    donations();
  }

  Future<void> reject(int id) async {
    isAccepting = true;
    update();
    await DonorCasesDataSource.rejectDonation(id);
    isAccepting = false;
    update();
    donations();
  }

  bool isLoadingDonation2 = false ;

  Future<void> donationUpdate(int id) async {
    final data = {
      "amount": amountCont.text,
      "status": statusCont.text,
    };
    isLoadingDonation2 = true;
    update();
    bool success = await DonorCasesDataSource.updateDonorCase(donation!.id!,data);
    if (success) donations();
    isLoadingDonation2 = false;
    update();
  }

  bool isLoading = false;


  bool isLoadingDel = false;
  Future<void> deleteDonation(int id) async {
    isLoadingDel = true ;
    update();
    await DonorCasesDataSource.deleteDonorCase(id: id);
    isLoadingDel = false ;
    update();
    donations();
    update();
  }

  @override
  void onInit() {
    super.onInit();
  }
}
