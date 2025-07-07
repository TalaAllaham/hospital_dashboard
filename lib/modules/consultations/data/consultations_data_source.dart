import 'package:get/get.dart';

import '../../../core/const/const_api.dart';
import '../../../core/network/api_enum.dart';
import '../../../core/network/api_helper.dart';
import 'consultations_model.dart';

class ConsultationsDataSource {

  static ApiHelper apiHelper = ApiHelper();

  static Future<List<ConsultationsModel>> getAllConsultations() async {
    var response = await apiHelper.sendRequest(context: Get.context!,
      endPoint: ConstApi.consultations,
      method: RequestType.get,
    );
    List data = response['data'];
    List<ConsultationsModel> consultations = data.map((e) => ConsultationsModel.fromJson(e)).toList();
    return consultations;
  }

  static Future<void> deleteConsultation({required int id}) async =>
      await apiHelper.sendRequest(
          context: Get.context!,
          endPoint: ConstApi.deleteConsultation(id),
          method: RequestType.delete
      );
}

