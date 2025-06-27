import 'dart:convert';
import 'dart:developer';
import '../../../core/const/const_api.dart';
import '../../../core/network/network_helper.dart';
import '../../../core/storage/storage_helper.dart';

class AuthDataSource {

  static Future<void> login(String email, String password) async {
    var response = await NetworkHelper().post(
        ConstApi.login,
        body: {
          "email": email,
          "password": password,
        }
    );
    log(jsonEncode(response.data));
    String token = response.data['token'];
    await StorageHelper().setToken(token);

  }
}