import 'package:get/get.dart';
import 'package:web_project/core/core_component/app_toast.dart';
import 'package:web_project/core/network/api_helper.dart';
import '../../../../core/const/const_api.dart';
import '../../../../core/network/api_enum.dart';
import 'donor_cases_model.dart';

class DonorCasesDataSource {

  static ApiHelper apiHelper = ApiHelper();

  static Future<List<DonorCase>> getAllDonorCases() async {
    var response = await apiHelper.sendRequest(
        context: Get.context!,
        endPoint: ConstApi.donations,
        method: RequestType.get
    );
    List<dynamic> data = response['data'];
    List<DonorCase> donations = data.map((e) => DonorCase.fromJson(e)).toList();
    return donations;
  }

  // static Future<DonorCase> getDonorCaseInfo(int id) async {
  //   var response = await apiHelper.sendRequest(
  //       context: Get.context!,
  //       endPoint: ConstApi.donationInfo(id),
  //       method: RequestType.get
  //
  //   );
  //   var data = response['data'];
  //   var donation = data.map((e) => DonorCase.fromJson(e));
  //   return donation;
  // }

  static Future<bool> acceptDonation(int id,Map<String,dynamic> donationData) async {
    var response = await apiHelper.sendRequest(
        context: Get.context!,
        endPoint: ConstApi.acceptDonation(id),
        method: RequestType.post,
        body: donationData
    );
    if (response != null) {
      AppToast.showToast(message: "تمت الموافقة على حالة التبرع");
      Get.back();
      return true;
    }
    return false;
  }

  static Future<bool> rejectDonation(int id) async {
    var response = await apiHelper.sendRequest(
        context: Get.context!,
        endPoint: ConstApi.rejectDonation(id),
        method: RequestType.post,
        body: null
    );
    if (response != null) {
      AppToast.showToast(message: "تم رفض حالة التبرع");
      return true;
    }
    return false;
  }

  static Future<bool> updateDonorCase(int id,
      Map<String, dynamic> donationData) async {
    final response = await apiHelper.sendRequest(
        context: Get.context!,
        endPoint: ConstApi.updateDonation(id),
        method: RequestType.put,
        body: donationData
    );
    if (response != null) {
      AppToast.showToast(message: "تم تعديل حالة التبرع بنجاح");
      Get.back();
      return true;
    }
    return false;
  }

  static Future<bool> deleteDonorCase({required int id}) async {
    var response = await apiHelper.sendRequest(
      context: Get.context!,
      endPoint: ConstApi.deleteDonation(id),
      method: RequestType.delete,
    );
    if (response != null) {
      AppToast.showToast(message: "تم حذف حالة التبرع بنجاح");
      Get.back();
      return true;
    }
    return false;
  }
}
