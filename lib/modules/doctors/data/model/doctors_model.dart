import 'package:web_project/modules/specialties/data/model/speciality_model.dart';

class Doctor {
  final int id;
  final int specialtyId;
  final int userId;
  final String firstName;
  final String fatherName;
  final String lastName;
  final String gender;
  final String birthDate;
  final String nationalNumber;
  final String address;
  final String phone;
  final String email;
  final String licenseNumber;
  final String experienceYears;
  final String meetCost;
  final String image;
  final String bio;
  final String createdAt;
  final String updatedAt;
  final String? imageUrl;
  final SpecialityModel specialty;
  final List<ShiftModel> shifts;

  Doctor({
    required this.id,
    required this.specialtyId,
    required this.userId,
    required this.firstName,
    required this.fatherName,
    required this.lastName,
    required this.gender,
    required this.birthDate,
    required this.nationalNumber,
    required this.address,
    required this.phone,
    required this.email,
    required this.licenseNumber,
    required this.experienceYears,
    required this.meetCost,
    required this.image,
    required this.bio,
    required this.createdAt,
    required this.updatedAt,
    required this.imageUrl,
    required this.specialty,
    required this.shifts,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: json['id'] ?? 0,
      specialtyId: json['specialty_id'] ?? 0,
      userId: json['user_id'] ?? 0,
      firstName: json['first_name'] ?? '',
      fatherName: json['father_name'] ?? '',
      lastName: json['last_name'] ?? '',
      gender: json['gender'] ?? '',
      birthDate: json['birth_date'] ?? '',
      nationalNumber: json['national_number'] ?? '',
      address: json['address'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      licenseNumber: json['license_number'] ?? '',
      experienceYears: json['experience_years'] ?? '',
      meetCost: json['meet_cost'] ?? '',
      image: json['image'] ?? '',
      bio: json['bio'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      imageUrl: json['image_url'],
      specialty: json['specialty'] != null
          ? SpecialityModel.fromJson(json['specialty'])
          : SpecialityModel.empty(),
      shifts: json['shifts'] != null
          ? List<ShiftModel>.from(
          json['shifts'].map((e) => ShiftModel.fromJson(e)))
          : [],
    );
  }
}

class ShiftModel {
  int? dayId;
  String? from;
  String? to;

  ShiftModel({this.dayId, this.from, this.to});

  factory ShiftModel.fromJson(Map<String, dynamic> json) {
    return ShiftModel(
      dayId: json['day_id'],
      from: json['from'],
      to: json['to'],
    );
  }
}
