import 'package:get/get.dart';
import '../../../../core/const/const_api.dart';
import '../../../../core/network/api_enum.dart';
import '../../../../core/network/api_helper.dart';
import '../model/appointments_req_model.dart';

class AppRequestsDataSource {
  static ApiHelper apiHelper = ApiHelper();

  static Future<List<AppointmentsReq>> getAllAppRequests() async {
    var response = await apiHelper.sendRequest(context: Get.context!,
      endPoint: ConstApi.appointmentRequests,
      method: RequestType.get,
    );
    List data = response['data'];
    List<AppointmentsReq> appRequests = data.map((e) => AppointmentsReq.fromJson(e)).toList();
    return appRequests;
  }
}