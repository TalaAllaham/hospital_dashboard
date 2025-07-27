import 'package:get/get.dart';
import 'package:web_project/modules/appointments%20requests/data/model/appointments_req_model.dart';

import '../../data/data_source/app_req_data_source.dart';

class AppRequestController extends GetxController {

  List<AppointmentsReq>? data=[];

  bool isLoadingApp = false;

  Future<void> appointments() async {
    isLoadingApp = true;
    update();
    data = await AppRequestsDataSource.getAllAppRequests();
    isLoadingApp = false;
    update();
  }

@override
  void onInit() {
    super.onInit();
  }
}
