import 'package:get/get.dart';
import 'package:web_project/core/core_component/app_toast.dart';
import 'package:web_project/core/network/api_helper.dart';
import 'package:web_project/modules/diseases/data/diseases_model.dart';
import '../../../../core/const/const_api.dart';
import '../../../../core/network/api_enum.dart';

class DiseasesDataSource {

  static ApiHelper apiHelper = ApiHelper();

  static Future<List<Diseases>> getAllDiseases() async {
    var response = await apiHelper.sendRequest(
        context: Get.context!,
        endPoint: ConstApi.diseases,
        method: RequestType.get
    );
    List<dynamic> data = response['data'];
    List<Diseases> diseases = data.map((e) => Diseases.fromJson(e)).toList();
    return diseases;
  }

  // static Future<Diseases> getDiseaseInfo(int id) async {
  //   var response = await apiHelper.sendRequest(
  //       context: Get.context!,
  //       endPoint: ConstApi.diseaseInfo(id),
  //       method: RequestType.get
  //   );
  //   var data = response['data'];
  //   var disease = data.map((e) => Diseases.fromJson(e));
  //   return disease;
  // }

  static Future<bool> updateDisease(int id, Map<String, dynamic> diseaseData) async {
    final response = await apiHelper.sendRequest(
        context: Get.context!,
        endPoint: ConstApi.updateDisease(id),
        method: RequestType.put,
        body: diseaseData
    );
    if (response != null) {
      AppToast.showToast(message: "تم تعديل الحالة المرضية بنجاح");
      Get.back();
      return true;
    }
    return false;
  }

  static Future<bool> deleteDisease({required int id}) async {
    var response = await apiHelper.sendRequest(
      context: Get.context!,
      endPoint: ConstApi.deleteDisease(id),
      method: RequestType.delete,
    );
    if (response != null) {
      AppToast.showToast(message: "تم حذف الحالة المرضية بنجاح");
      Get.back();
      return true;
    }
    return false;
  }
}
