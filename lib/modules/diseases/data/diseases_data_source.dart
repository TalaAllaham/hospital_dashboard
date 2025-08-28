import 'package:get/get.dart';
import 'package:web_project/core/core_component/my_snackbar.dart';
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

  static Future<bool> updateDisease(int id, Map<String, dynamic> diseaseData) async {
    final response = await apiHelper.sendRequest(
        context: Get.context!,
        endPoint: ConstApi.updateDisease(id),
        method: RequestType.put,
        body: diseaseData
    );
    if (response != null) {
      Get.back();
      MySnackBar.show(message: "تم تعديل الحالة المرضية بنجاح !");
      return true;
    }
    return false;
  }

  static Future<void> deleteDisease({required int id}) async {
      await apiHelper.sendRequest(
      context: Get.context!,
      endPoint: ConstApi.deleteDisease(id),
      method: RequestType.delete,
    );
  }
}
