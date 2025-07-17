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
  final Specialty? specialty;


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
    specialty : json['specialty'] != null ? Specialty.fromJson(json['specialty']) : null
    );
  }
}

class Doctor {
  int? id;
  int? specialtyId;
  int? userId;
  String? firstName;
  String? fatherName;
  String? lastName;
  String? gender;
  String? birthDate;
  String? nationalNumber;
  String? address;
  String? phone;
  String? email;
  String? licenseNumber;
  String? experienceYears;
  String? meetCost;
  String? image;
  String? bio;
  String? createdAt;
  String? updatedAt;
  String? imageUrl;

  Doctor(
      {required this.id,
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
        required this.imageUrl});

  Doctor.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    specialtyId = json['specialty_id'];
    userId = json['user_id'];
    firstName = json['first_name'];
    fatherName = json['father_name'];
    lastName = json['last_name'];
    gender = json['gender'];
    birthDate = json['birth_date'];
    nationalNumber = json['national_number'];
    address = json['address'];
    phone = json['phone'];
    email = json['email'];
    licenseNumber = json['license_number'];
    experienceYears = json['experience_years'];
    meetCost = json['meet_cost'];
    image = json['image'];
    bio = json['bio'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    imageUrl = json['image_url'];
  }
}

class Patient {
  int? id;
  int? userId;
  String? firstName;
  String? fatherName;
  String? lastName;
  String? gender;
  String? birthDate;
  String? nationalNumber;
  String? address;
  String? phone;
  String? email;
  String? socialStatus;
  String? emergencyNum;
  String? insuranceCompany;
  String? insuranceNum;
  int? smoker;
  int? pregnant;
  String? bloodType;
  String? geneticDiseases;
  String? chronicDiseases;
  String? drugAllergy;
  String? lastOperations;
  String? presentMedicines;
  String? status;
  String? createdAt;
  String? updatedAt;

  Patient({required this.id,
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
    required this.socialStatus,
    required this.emergencyNum,
    required this.insuranceCompany,
    required this.insuranceNum,
    required this.smoker,
    required this.pregnant,
    required this.bloodType,
    required this.geneticDiseases,
    required this.chronicDiseases,
    required this.drugAllergy,
    required this.lastOperations,
    required this.presentMedicines,
    required this.status,
    required this.createdAt,
    required this.updatedAt});

  Patient.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    firstName = json['first_name'];
    fatherName = json['father_name'];
    lastName = json['last_name'];
    gender = json['gender'];
    birthDate = json['birth_date'];
    nationalNumber = json['national_number'];
    address = json['address'];
    phone = json['phone'];
    email = json['email'];
    socialStatus = json['social_status'];
    emergencyNum = json['emergency_num'];
    insuranceCompany = json['insurance_company'];
    insuranceNum = json['insurance_num'];
    smoker = json['smoker'];
    pregnant = json['pregnant'];
    bloodType = json['blood_type'];
    geneticDiseases = json['genetic_diseases'];
    chronicDiseases = json['chronic_diseases'];
    drugAllergy = json['drug_allergy'];
    lastOperations = json['last_operations'];
    presentMedicines = json['present_medicines'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
}

  class Specialty {
    int? id;
    String? name;
    String? createdAt;
    String? updatedAt;

    Specialty({this.id, this.name, this.createdAt, this.updatedAt});

    Specialty.fromJson(Map<String, dynamic> json) {
      id = json['id'];
      name = json['name'];
      createdAt = json['created_at'];
      updatedAt = json['updated_at'];
    }
  }
