import 'package:get/get.dart';

import '../../../../core/storage/storage_helper.dart';

class SpecialityController extends GetxController {
  final RxList<Map<String, dynamic>> specialties = <Map<String, dynamic>>[].obs;

  Future<void> addSpecialty(String name1,String name2) async {
    await StorageHelper().addSpeciality(name1,name2);
  }

  // Future<void> removeSpecialty(String name) async {
  //   await StorageHelper().removeSpeciality(name);
  //   loadSpecialties();
  // }
}
