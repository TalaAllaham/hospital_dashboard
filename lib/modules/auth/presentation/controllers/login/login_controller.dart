import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_project/modules/patients/presentation/screens/patients_screen.dart';
import '../../../../../core/base_controllers/send_data_controller.dart';
import '../../../../../core/core_component/my_snackbar.dart';
import '../../../data/auth_data_source.dart';

class LoginController extends GetxController{

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

bool isloading=false;
Future<void> loginFucation()async{
  isloading=true;
  update();
await  AuthDataSource.login(
      emailController.text,
      passwordController.text
  );
isloading=false;
  update();
}





  @override
  void onClose() {
    super.onClose();
    emailController.dispose();
    passwordController.dispose();
  }



}