import 'package:web_project/modules/specialties/data/model/speciality_model.dart';
import '../../doctors/data/model/doctors_model.dart';
import '../../patients/data/model/patient_model.dart';

class Diseases {
  int? id;
  int? specialtyId;
  int? doctorId;
  int? patientId;
  String? patientStatus;
  int? availableMoney;
  int? neededAmount;
  int? collectedAmount;
  String? urgencyLevel;
  String? finalTime;
  String? donationStatus;
  String? createdAt;
  String? updatedAt;
  int? isShown;
  Doctor? doctor;
  Patient? patient;
  SpecialityModel? specialty;
  //bool isCompleted;

  Diseases({
    this.id,
    this.specialtyId,
    this.doctorId,
    this.patientId,
    this.patientStatus,
    this.availableMoney,
    this.neededAmount,
    this.collectedAmount,
    this.urgencyLevel,
    this.finalTime,
    this.donationStatus,
    this.createdAt,
    this.updatedAt,
    this.isShown,
    this.doctor,
    this.patient,
    this.specialty,
    //required this.isCompleted
  });

  Diseases.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    specialtyId = json['specialty_id'] ?? 0;
    doctorId = json['doctor_id'] ?? 0;
    patientId = json['patient_id'] ?? 0;
    patientStatus = json['patient_status'] ?? " ";
    availableMoney = json['available_money'] ?? 0;
    neededAmount = json['needed_amount'] ?? 0;
    collectedAmount = json['collected_amount'] ?? 0;
    urgencyLevel = json['urgency_level'] ?? "";
    finalTime = json['final_time'] ?? " ";
    donationStatus = json['donation_status'] ?? "";
    createdAt = json['created_at'] ?? "";
    updatedAt = json['updated_at'] ?? "";
    isShown = json['is_shown'] ?? 0;
    doctor =
    json['doctor'] != null ? Doctor.fromJson(json['doctor']) : null;
    patient =
    json['patient'] != null ? Patient.fromJson(json['patient']) : null;
    specialty = json['specialty'] != null
        ? SpecialityModel.fromJson(json['specialty'])
        : null;
   // isCompleted = json['is_completed'];
  }
}