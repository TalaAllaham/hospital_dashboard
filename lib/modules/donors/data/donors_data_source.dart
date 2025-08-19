import 'package:get/get.dart';
import 'package:web_project/core/core_component/my_snackbar.dart';
import 'package:web_project/core/network/api_helper.dart';
import '../../../../core/const/const_api.dart';
import '../../../../core/network/api_enum.dart';
import 'donor_model.dart';

class DonorsDataSource {

  static ApiHelper apiHelper = ApiHelper();

  static Future<List<Donor>> getAllDonors() async {
    var response = await apiHelper.sendRequest(
        context: Get.context!,
        endPoint: ConstApi.donors,
        method: RequestType.get
    );
    List<dynamic> data = response['data'];
    List<Donor> donors = data.map((e) => Donor.fromJson(e)).toList();
    return donors;
  }


  static Future<void> deleteDonor({required int id}) async {
      await apiHelper.sendRequest(
      context: Get.context!,
      endPoint: ConstApi.deleteDonor(id),
      method: RequestType.delete,
    );
  }
}