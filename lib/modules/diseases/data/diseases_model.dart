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
  Specialty? specialty;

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
    this.specialty});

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
    json['doctor'] != null ? new Doctor.fromJson(json['doctor']) : null;
    patient =
    json['patient'] != null ? new Patient.fromJson(json['patient']) : null;
    specialty = json['specialty'] != null
        ? new Specialty.fromJson(json['specialty'])
        : null;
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

     Doctor({this.id,
       this.specialtyId,
       this.userId,
       this.firstName,
       this.fatherName,
       this.lastName,
       this.gender,
       this.birthDate,
       this.nationalNumber,
       this.address,
       this.phone,
       this.email,
       this.licenseNumber,
       this.experienceYears,
       this.meetCost,
       this.image,
       this.bio,
       this.createdAt,
       this.updatedAt,
       this.imageUrl});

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

   Patient({
   this.id,
   this.userId,
   this.firstName,
   this.fatherName,
   this.lastName,
   this.gender,
   this.birthDate,
   this.nationalNumber,
   this.address,
   this.phone,
   this.email,
   this.socialStatus,
   this.emergencyNum,
   this.insuranceCompany,
   this.insuranceNum,
   this.smoker,
   this.pregnant,
   this.bloodType,
   this.geneticDiseases,
   this.chronicDiseases,
   this.drugAllergy,
   this.lastOperations,
   this.presentMedicines,
   this.status,
   this.createdAt,
   this.updatedAt});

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