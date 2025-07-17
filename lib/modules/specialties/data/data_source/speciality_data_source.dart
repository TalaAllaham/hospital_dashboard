

import 'package:extended_image/extended_image.dart';
import 'package:get/get.dart';
import 'package:web_project/core/const/const_api.dart';
import 'package:web_project/core/network/api_enum.dart';
import 'package:web_project/core/network/api_helper.dart';
import 'package:web_project/modules/specialties/data/model/speciality_model.dart';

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



  static Future<void> storeSpeciality(Map<String,dynamic> specialityData) async {
    await apiHelper.sendRequest(context: Get.context!,
        endPoint: ConstApi.storeSpeciality,
        method: RequestType.post,
        body: specialityData
    );
    //log(response.data.length.toString());
    //log(jsonEncode(response.data));
  }


  static Future<void> updateSpeciality(int id,Map<String,dynamic> specialityData) async {
    await apiHelper.sendRequest(
        context: Get.context!,
        endPoint: ConstApi.updateSpeciality(id),
        method: RequestType.put,
        body: specialityData
    );
    //log(response.data.length.toString());
    //log(jsonEncode(response.data));
  }

  static Future<void> deleteSpeciality({required int id}) async =>
      await apiHelper.sendRequest(
          context: Get.context!,
          endPoint: ConstApi.deleteSpeciality(id),
          method: RequestType.delete
      );
}

