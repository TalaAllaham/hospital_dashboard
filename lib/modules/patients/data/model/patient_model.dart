class Patient {
  final int id;
  final int user_id;
  final String firstName;
  final String fatherName;
  final String lastName;
  final String gender;
  final String birthDate;
  final String nationalNumber;
  final String address;
  final String phone;
  final String email;
  final String socialStatus;
  final String emergencyNum;
  final String insuranceCompany;
  final String insuranceNum;
  final int smoker;
  final int pregnant;
  final String bloodType;
  final String geneticDiseases;
  final String chronicDiseases;
  final String drugAllergy;
  final String lastOperations;
  final String presentMedicines;
  final String status;
  final String createdAt;
  final String updatedAt;
  final String pass;
  final String confpass;

  Patient({
    required this.pass,
    required this.confpass,
    required this.id,
    required this.user_id,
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
    required this.updatedAt,
  });

  factory Patient.fromJson(Map<String, dynamic> json) {
    return Patient(
      id: json['id'] ?? 0,
      user_id: json['user_id'] ?? 0,
      firstName: json['first_name'] ?? '',
      fatherName: json['father_name'] ?? '',
      lastName: json['last_name'] ?? '',
      gender: json['gender'] ?? '',
      birthDate: json['birth_date'] ?? '',
      nationalNumber: json['national_number'] ?? '',
      address: json['address'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      socialStatus: json['social_status'] ?? '',
      emergencyNum: json['emergency_num'] ?? '',
      insuranceCompany: json['insurance_company'] ?? '',
      insuranceNum: json['insurance_num'] ?? '',
      smoker: json['smoker'] ?? 0,
      pregnant: json['pregnant'] ?? 0,
      bloodType: json['blood_type'] ?? '',
      geneticDiseases: json['genetic_diseases'] ?? '',
      chronicDiseases: json['chronic_diseases'] ?? '',
      drugAllergy: json['drug_allergy'] ?? '',
      lastOperations: json['last_operations'] ?? '',
      presentMedicines: json['present_medicines'] ?? '',
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      pass: json['password'] ?? '',
      confpass: json['password_confirmation'] ?? '',
    );
  }

}
