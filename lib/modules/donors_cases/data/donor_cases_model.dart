class DonorCase {
  int? id;
  int? donorId;
  int? diseaseId;
  String? image;
  int? amount;
  String? status;
  String? createdAt;
  String? updatedAt;
  Disease? disease;
  Donor? donor;

  DonorCase(
      {this.id,
        this.donorId,
        this.diseaseId,
        this.image,
        this.amount,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.disease,
        this.donor});

  DonorCase.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    donorId = json['donor_id'];
    diseaseId = json['disease_id'];
    image = json['image'];
    amount = json['amount'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    disease =
    json['disease'] != null ? new Disease.fromJson(json['disease']) : null;
    donor = json['donor'] != null ? new Donor.fromJson(json['donor']) : null;
  }
}

class Disease {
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

  Disease({this.id,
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
    this.isShown});

  Disease.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    specialtyId = json['specialty_id'];
    doctorId = json['doctor_id'];
    patientId = json['patient_id'];
    patientStatus = json['patient_status'];
    availableMoney = json['available_money'];
    neededAmount = json['needed_amount'];
    collectedAmount = json['collected_amount'];
    urgencyLevel = json['urgency_level'];
    finalTime = json['final_time'];
    donationStatus = json['donation_status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    isShown = json['is_shown'];
  }
}
class Donor {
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
  String? country;
  String? createdAt;
  String? updatedAt;

  Donor({this.id,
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
    this.country,
    this.createdAt,
    this.updatedAt});

  Donor.fromJson(Map<String, dynamic> json) {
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
    country = json['country'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
}