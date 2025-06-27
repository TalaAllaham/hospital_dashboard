import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_project/modules/patients/presentation/screens/patients_screen.dart';
import '../../../../../core/base_controllers/send_data_controller.dart';
import '../../../../../core/core_component/my_snackbar.dart';
import '../../../data/auth_data_source.dart';

class LoginController extends SendDataController<void>{

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Future<void> apiCall() => AuthDataSource.login(
      emailController.text,
      passwordController.text
  );



  @override
  void onSuccess() {
    Get.offAllNamed(PatientsScreen.name);
  }

  @override
  void onFail() {
    MySnackBar.show(message: message ?? "حدث خطأ غير متوقع");
  }

  @override
  void onClose() {
    super.onClose();
    emailController.dispose();
    passwordController.dispose();
  }



}