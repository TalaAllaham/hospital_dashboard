import '../../../doctors/data/model/doctors_model.dart';
import '../../../patients/data/model/patient_model.dart';
import '../../../specialties/data/model/speciality_model.dart';

class Appointments {
  final int id;
  final int specialtyId;
  final int doctorId;
  final int patientId;
  final String? workDay;
  final String? workTime;
  final int? meetCost;
  final String? meetStatus;
  final String? createdAt;
  final String? updatedAt;
  final Doctor? doctor;
  final Patient? patient;
  final SpecialityModel? specialty;


  Appointments({
    required this.id,
    required this.specialtyId,
    required this.doctorId,
    required this.patientId,
    required this.workDay,
    required this.workTime,
    required this.meetCost,
    required this.meetStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.doctor,
    required this.patient,
    this.specialty});


  factory Appointments.fromJson(Map<String, dynamic> json) {
    return Appointments(
    id : json['id'],
    specialtyId : json['specialty_id'],
    doctorId : json['doctor_id'],
    patientId : json['patient_id'],
    workDay : json['work_day'],
    workTime : json['work_time'],
    meetCost : json['meet_cost'],
    meetStatus : json['meet_status'],
    createdAt : json['created_at'],
    updatedAt : json['updated_at'],
    doctor :
    json['doctor'] != null ?  Doctor.fromJson(json['doctor']) : null,
    patient :
    json['patient'] != null ? Patient.fromJson(json['patient']) : null,
    specialty : json['specialty'] != null ? SpecialityModel.fromJson(json['specialty']) : null
    );
  }
}