import 'package:web_project/modules/specialties/data/model/speciality_model.dart';

import '../../../doctors/data/model/doctors_model.dart';
import '../../../patients/data/model/patient_model.dart';

class AppointmentsReq {
  int? id;
  int? specialtyId;
  int? doctorId;
  int? patientId;
  String? createdAt;
  String? updatedAt;
  Patient? patient;
  Doctor? doctor;
  SpecialityModel? specialty;

  AppointmentsReq({
    this.id,
    this.specialtyId,
    this.doctorId,
    this.patientId,
    this.createdAt,
    this.updatedAt,
    this.patient,
    this.doctor,
    this.specialty});

  AppointmentsReq.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    specialtyId = json['specialty_id'];
    doctorId = json['doctor_id'];
    patientId = json['patient_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    patient =
    json['patient'] != null ? Patient.fromJson(json['patient']) : null;
    doctor =
    json['doctor'] != null ? Doctor.fromJson(json['doctor']) : null;
    specialty = json['specialty'] != null
        ? SpecialityModel.fromJson(json['specialty'])
        : null;
  }
}