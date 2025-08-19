import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/core_component/my_snackbar.dart';
import '../../../doctors/data/data_source/doctors_data_source.dart';
import '../../../doctors/data/model/doctors_model.dart' as doc;
import '../../../patients/data/data_source/patients_data_source.dart';
import '../../../patients/data/model/patient_model.dart'as pt;
import '../../../specialties/data/data_source/speciality_data_source.dart';
import '../../../specialties/data/model/speciality_model.dart';
import '../../data/data_source/appointment_data_source.dart';
import '../../data/model/appointment_model.dart';

class AppointmentController extends GetxController {

  Appointments? appointment;

  String? selectedSpecialityId;
  String? selectedDoctorId;
  String? selectedPatientId;
  final dateCont = TextEditingController();
  final timeCont = TextEditingController();
  final statusCont = TextEditingController();

  List<SpecialityModel>? spil;
  List<doc.Doctor>? doct;
  List<pt.Patient>? pat;
  List<doc.Doctor>? filteredDoctors = [];
  bool isLoadingData = false;

  void onSpecialitySelected(String? id) {
    selectedSpecialityId = id;
    // فلترة الأطباء
    filteredDoctors = doct
        ?.where((doc) => doc.specialty.id.toString() == id)
        .toList();
    selectedDoctorId = null; // إلغاء الاختيار السابق
    update();
  }

  List<DropdownMenuItem<String>> get specialityItems {
    return spil?.map((s) {
      return DropdownMenuItem(
        value: s.id.toString(),
        child: Text(s.name),
      );
    }).toList() ?? [];
  }

  List<DropdownMenuItem<String>> get patientData {
    return pat?.map((s) {
      return DropdownMenuItem(
        value: s.id.toString(),
        child: Text("${s.firstName} ${s.fatherName} ${s.lastName}"),
      );
    }).toList() ?? [];
  }

  List<DropdownMenuItem<String>> get doctorItems {
    return filteredDoctors?.map((d) {
      return DropdownMenuItem(
        value: d.id.toString(),
        child: Text("${d.firstName} ${d.fatherName} ${d.lastName}"),
      );
    }).toList() ?? [];
  }

  Future<void> GetAllData() async {
    isLoadingData = true;
    update();
    spil = await SpecialityDataSource.getAllSpecialities();
    doct = await DoctorsDataSource.getAllDoctors();
    pat = await PatientsDataSource.getAllPatients();
    isLoadingData = false;
    update();
  }

  bool isLoading2 = false;

  Future<void> storeAppointment() async {
    final data = {
      "work_day": dateCont.text,
      "work_time": timeCont.text,
      "patient_id": selectedPatientId,
      "specialty_id": selectedSpecialityId,
      "doctor_id": selectedDoctorId,
    };
    isLoading2 = true;
    update();
    await AppointmentDataSource.storeAppointment(data);
    isLoading2 = false;
    update();
    appointments();
    update();
  }

  bool isUpdating = false;

  Future<void> updateAppointment(int id) async {
    final data = {
      "work_day": dateCont.text,
      "work_time": timeCont.text,
      "meet_status": statusCont.text    };
    isUpdating = true;
    update();
    await AppointmentDataSource.updateAppointment(id, data);
    isUpdating = false;
    update();
    appointments();
    update();
  }

  List<Appointments>? data = [];

  bool isLoading = false;

  Future<void> appointments() async {
    isLoading = true;
    update();
    data = await AppointmentDataSource.getAllAppointments();
    isLoading = false;
    update();
  }

  bool isLoadingDel = false;

  Future<void> deleteAppointment(int id) async {
    isLoadingDel = true;
    update();
    await AppointmentDataSource.deleteAppointment(id: id);
    isLoadingDel = false;
    update();
    Get.back();
    MySnackBar.show(message: "تم حذف الموعد بنجاح !");
    appointments();
    update();
  }

  void initData({
    required String workDay,
    required String workTime,
    required String status,
  }) {
    dateCont.text = workDay;
    timeCont.text = workTime;
    statusCont.text = status;
  }
}