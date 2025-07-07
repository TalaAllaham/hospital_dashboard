import 'package:flutter/material.dart';
import 'package:get/get.dart';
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