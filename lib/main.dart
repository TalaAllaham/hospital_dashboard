import 'package:dio/browser.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/const/colors.dart';
import 'package:web_project/modules/appointments/presentation/screens/add_appointment_screen.dart';
import 'package:web_project/modules/appointments/presentation/screens/appointments_screen.dart';
import 'package:web_project/modules/appointments/presentation/screens/edit_appointment_screen.dart';
import 'package:web_project/modules/auth/presentation/screens/login_screen.dart';
import 'package:get/get.dart';
import 'package:web_project/modules/doctors/presentation/screens/add_doctor_screen.dart';
import 'package:web_project/modules/doctors/presentation/screens/doctor_info_screen.dart';
import 'package:web_project/modules/doctors/presentation/screens/doctors_screen.dart';
import 'package:web_project/modules/doctors/presentation/screens/edit_doctor_screen.dart';
import 'package:web_project/modules/specialties/presentation/screens/specialties_screen.dart';
import 'modules/appointments requests/presentation/screens/appointments_requests_screen.dart';
import 'modules/cases/presentation/screens/cases_screen.dart';
import 'modules/consultations/presentation/screens/consultations_screen.dart';
import 'modules/donors/presentation/screens/donors_screen.dart';
import 'modules/hospital/presentation/controllers/about_controller.dart';
import 'modules/hospital/presentation/screens/about_hos_screen.dart';
import 'modules/patients/presentation/screens/add_patient_screen.dart';
import 'modules/patients/presentation/screens/patient_info_screen.dart';
import 'modules/patients/presentation/screens/patients_screen.dart';
import 'modules/patients/presentation/screens/edit_patient_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (_, __, ___) => GetMaterialApp(
        initialBinding: BindingsBuilder(() {
          Get.put(AboutController());
        }),
        locale: const Locale('ar'),
        debugShowCheckedModeBanner: false,
        getPages: pages
          // LoginScreen.page,
          // DoctorsScreen.page,
          // DoctorInfoScreen.page,
          // PatientsScreen.page,
          // CaseScreen.page,
          // ConsultationsScreen.page,
          // DonorsScreen.page,
          // PatientInfoScreen.page,
          // AddPatientScreen.page,
          // AddDoctorScreen.page,
          // EditPatientScreen.page,
          // EditDoctorScreen.page,
          // AppointmentsScreen.page,
          // SpecialtiesScreen.page,
          // AboutHosScreen.page,
          // AddAppointmentScreen.page,
          // EditAppointmentScreen.page,
          // AppointmentsRequestsScreen.page,
      ),
    );
  }
}
