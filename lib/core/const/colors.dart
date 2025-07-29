import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_project/modules/donors_cases/presentation/screens/donor_cases_info_screen.dart';
import '../../modules/appointments requests/presentation/screens/appointments_requests_screen.dart';
import '../../modules/appointments/presentation/screens/add_appointment_screen.dart';
import '../../modules/appointments/presentation/screens/appointments_screen.dart';
import '../../modules/appointments/presentation/screens/edit_appointment_screen.dart';
import '../../modules/auth/presentation/screens/login_screen.dart';
import '../../modules/consultations/presentation/screens/consultations_screen.dart';
import '../../modules/diseases/presentation/screens/disease_info_screen.dart';
import '../../modules/diseases/presentation/screens/diseases_screen.dart';
import '../../modules/doctors/presentation/screens/add_doctor_screen.dart';
import '../../modules/doctors/presentation/screens/doctor_info_screen.dart';
import '../../modules/doctors/presentation/screens/doctors_screen.dart';
import '../../modules/doctors/presentation/screens/edit_doctor_screen.dart';
import '../../modules/donors/presentation/screens/donors_screen.dart';
import '../../modules/donors_cases/presentation/screens/donors_cases_screen.dart';
import '../../modules/hospital/presentation/screens/about_hos_screen.dart';
import '../../modules/patients/presentation/screens/add_patient_screen.dart';
import '../../modules/patients/presentation/screens/edit_patient_screen.dart';
import '../../modules/patients/presentation/screens/patient_info_screen.dart';
import '../../modules/patients/presentation/screens/patients_screen.dart';
import '../../modules/specialties/presentation/screens/specialties_screen.dart';

class ConstColors {

  static const teal = Colors.teal;
  static const skyBlue = Color.fromRGBO(210,246,250,30);
  static const darkBlue = Color.fromARGB(255,36, 79, 118);
  static const grey = Color(0xFFD7DAE1);
  static const white = Color(0xFFFFFFFF);
  static const red = Color(0xFFDF1414);
}
List<GetPage> pages = [
  LoginScreen.page,
  DoctorsScreen.page,
  DoctorInfoScreen.page,
  PatientsScreen.page,
  DiseasesScreen.page,
  ConsultationsScreen.page,
  DonorsScreen.page,
  DonorsCasesScreen.page,
  PatientInfoScreen.page,
  AddPatientScreen.page,
  AddDoctorScreen.page,
  EditPatientScreen.page,
  EditDoctorScreen.page,
  AppointmentsScreen.page,
  SpecialtiesScreen.page,
  AboutHosScreen.page,
  AddAppointmentScreen.page,
  EditAppointmentScreen.page,
  AppointmentsRequestsScreen.page,
  DonorCasesInfoScreen.page,
  DiseaseInfoScreen.page,
];