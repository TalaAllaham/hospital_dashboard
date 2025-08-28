import 'package:get/get.dart';
import 'package:web_project/core/const/const_api.dart';
import 'package:web_project/core/network/api_enum.dart';
import 'package:web_project/core/network/api_helper.dart';
import 'package:web_project/modules/specialties/data/model/speciality_model.dart';
import '../../../../core/core_component/my_snackbar.dart';

class SpecialityDataSource {
  static ApiHelper apiHelper = ApiHelper();

  static Future<List<SpecialityModel>> getAllSpecialities() async {
    var response = await apiHelper.sendRequest(
        endPoint: ConstApi.specialities,
        method: RequestType.get,
        context: Get.context!
    );
    List data = response['data'];
    List<SpecialityModel> specialities = data.map((e) =>
        SpecialityModel.fromJson(e)).toList();
    return specialities;
  }

  static Future<bool> storeSpeciality(Map<String,dynamic> specialityData) async {
   var response = await apiHelper.sendRequest(context: Get.context!,
        endPoint: ConstApi.storeSpeciality,
        method: RequestType.post,
        body: specialityData
    );
   if (response != null) {
     Get.back();
     MySnackBar.show(message: "تم إضافة الاختصاص بنجاح !");
     return true;
   }
   return false;
}

  static Future<bool> updateSpeciality(int id,Map<String,dynamic> specialityData) async {
    var response = await apiHelper.sendRequest(
        context: Get.context!,
        endPoint: ConstApi.updateSpeciality(id),
        method: RequestType.put,
        body: specialityData
    );
    if (response != null) {
    Get.back();
    MySnackBar.show(message: "تم تعديل الاختصاص بنجاح !");
    return true;
    }
    return false;
   }

  static Future<void> deleteSpeciality({required int id}) async =>
      await apiHelper.sendRequest(
          context: Get.context!,
          endPoint: ConstApi.deleteSpeciality(id),
          method: RequestType.delete
      );
}

