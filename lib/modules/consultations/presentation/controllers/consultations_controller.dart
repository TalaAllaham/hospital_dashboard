import 'package:get/get.dart';
import 'package:web_project/modules/consultations/data/consultations_data_source.dart';
import '../../data/consultations_model.dart';

class ConsultationsController extends GetxController {

  List<ConsultationsModel>? data=[];


  bool isLoadingConsultation = false;

  Future<void> consultations() async {
    isLoadingConsultation = true;
    update();
    data = await ConsultationsDataSource.getAllConsultations();
    isLoadingConsultation = false;
    update();
  }

  bool isLoadingDel = false;

  Future<void> deleteConsultation(int id) async {
    isLoadingDel = true;
    update();
    await ConsultationsDataSource.deleteConsultation(id: id);
    isLoadingDel = false;
    update();
    Get.back();
    update();
    consultations();
    update();
  }

  @override
  void onInit() {
    super.onInit();
  }
}