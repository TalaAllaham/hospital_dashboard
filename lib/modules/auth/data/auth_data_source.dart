import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_project/core/core_component/app_toast.dart';
import 'package:web_project/core/network/api_helper.dart';
import 'package:web_project/modules/auth/presentation/screens/login_screen.dart';
import '../../../core/const/const_api.dart';
import '../../../core/network/api_enum.dart';
import '../../../core/storage/storage_helper.dart';
import '../../patients/presentation/screens/patients_screen.dart';

class AuthDataSource {
  static ApiHelper apiHelper = ApiHelper();

  static Future<void> login(String email, String password) async {
    var response = await apiHelper.sendRequest(
        context: Get.context!,
        endPoint: ConstApi.login,
        method: RequestType.post,
        body: {
          "email": email,
          "password": password,
        }
    );
    if (response != null) {
      print(response['token']);
      final token = response['token'];
      AppToast.showToast(message: "تم تسجيل الدخول بنجاح ");
      await StorageHelper().setToken(token);
      Get.offAllNamed(PatientsScreen.name);
    }
  }


  static Future<void> logout() async {
    var response = await apiHelper.sendRequest(
      context: Get.context!,
      endPoint: ConstApi.logout,
      method: RequestType.post,
    );
    if (response != null) {
      AppToast.showToast(color: Colors.red,message: "تم تسجيل الخروج بنجاح ");
      StorageHelper().removeToken();
      Get.offAllNamed(LoginScreen.name);
    }
  }
}