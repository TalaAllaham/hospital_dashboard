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

//   var requests = <AppointmentRequest>[
//     AppointmentRequest(requester: 'أحمد', doctor: 'د. محمد', specialty: 'باطنية'),
//     AppointmentRequest(requester: 'سارة', doctor: 'د. فاطمة', specialty: 'جلدية'),
//   ].obs;
//
//   var selectedDates = <int, String>{}.obs;
//   var selectedTimes = <int, TimeOfDay>{}.obs;
//
//   List days = ["hhh"];
//   void setDay(int index, String day) {
//     selectedDates[index] = day;
//   }
//
//   void setTime(int index, TimeOfDay time) {
//     selectedTimes[index] = time;
//   }
// }
// class AppointmentRequest {
//   final String requester;
//   final String doctor;
//   final String specialty;
//
//   AppointmentRequest({
//     required this.requester,
//     required this.doctor,
//     required this.specialty,
//   });

@override
  void onInit() {
    super.onInit();
  }
}
