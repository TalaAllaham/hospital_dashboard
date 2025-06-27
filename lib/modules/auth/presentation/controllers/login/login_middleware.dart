import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:web_project/modules/patients/presentation/screens/patients_screen.dart';

import '../../../../../core/storage/storage_helper.dart';

class LoginMiddleware extends GetMiddleware {


  @override
  RouteSettings? redirect(String? route) {
    if(StorageHelper().hasToken){
      return const RouteSettings(
          name: PatientsScreen.name
      );
    }
    return null;
  }



}