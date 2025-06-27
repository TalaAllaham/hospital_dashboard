import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AboutController extends GetxController {
  final nameArController = TextEditingController();
  final nameEnController = TextEditingController();
  final fullNameController = TextEditingController();
  final birthDateController = TextEditingController();
  final addressController = TextEditingController();
  final nationalIdController = TextEditingController();

  final GetStorage storage = GetStorage();

  static const String _nameAr = 'nameAr';
  static const String _nameEn = 'nameEn';
  static const String _fullName = 'fullName';
  static const String _birthDate = 'birthDate';
  static const String _address = 'address';
  static const String _nationalId = 'nationalId';

  @override
  void onInit() {
    super.onInit();
    loadHospitalInfo();
  }

  void loadHospitalInfo() {
    nameArController.text = storage.read(_nameAr) ?? '';
    nameEnController.text = storage.read(_nameEn) ?? '';
    fullNameController.text = storage.read(_fullName) ?? '';
    birthDateController.text = storage.read(_birthDate) ?? '';
    addressController.text = storage.read(_address) ?? '';
    nationalIdController.text = storage.read(_nationalId) ?? '';
    update();
  }

  Future<void> addHospitalName(String nameAr, String nameEn) async {
    await storage.write(_nameAr, nameAr);
    await storage.write(_nameEn, nameEn);
    nameArController.text = nameAr;
    nameEnController.text = nameEn;
    update();
  }

  Future<void> updateHospitalInfo({
    required String fullName,
    required String birthDate,
    required String address,
    required String nationalId,
  }) async {
    await storage.write(_fullName, fullName);
    await storage.write(_birthDate, birthDate);
    await storage.write(_address, address);
    await storage.write(_nationalId, nationalId);

    fullNameController.text = fullName;
    birthDateController.text = birthDate;
    addressController.text = address;
    nationalIdController.text = nationalId;
    update();
  }

  @override
  void onClose() {
    nameArController.dispose();
    nameEnController.dispose();
    fullNameController.dispose();
    birthDateController.dispose();
    addressController.dispose();
    nationalIdController.dispose();
    super.onClose();
  }
}
