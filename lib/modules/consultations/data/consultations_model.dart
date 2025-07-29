import 'package:web_project/modules/specialties/data/model/speciality_model.dart';
import '../../patients/data/model/patient_model.dart';

class ConsultationsModel {
  int? id;
  int? specialtyId;
  int? patientId;
  String? question;
  String? createdAt;
  String? updatedAt;
  Patient? patient;
  SpecialityModel? specialty;

  ConsultationsModel({this.id,
    this.specialtyId,
    this.patientId,
    this.question,
    this.createdAt,
    this.updatedAt,
    this.patient,
    this.specialty});

  ConsultationsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    specialtyId = json['specialty_id'];
    patientId = json['patient_id'];
    question = json['question'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    patient =
    json['patient'] != null ? Patient.fromJson(json['patient']) : null;
    specialty = json['specialty'] != null
        ? SpecialityModel.fromJson(json['specialty'])
        : null;
  }
}