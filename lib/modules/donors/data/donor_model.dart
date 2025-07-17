class Donor {
  int id;
  int userId;
  String firstName;
  String fatherName;
  String lastName;
  String gender;
  String birthDate;
  String nationalNumber;
  String address;
  String phone;
  String email;
  String country;
  String createdAt;
  String updatedAt;

  Donor({
       required this.id,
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
       required this.country,
       required this.createdAt,
       required this.updatedAt
      });

  factory Donor.fromJson(Map<String, dynamic> json) {
    return Donor(
    id : json['id'],
    userId : json['user_id'],
    firstName : json['first_name'],
    fatherName : json['father_name'],
    lastName : json['last_name'],
    gender : json['gender'],
    birthDate : json['birth_date'],
    nationalNumber : json['national_number'],
    address : json['address'],
    phone : json['phone'],
    email : json['email'],
    country : json['country'],
    createdAt : json['created_at'],
    updatedAt : json['updated_at']
    );
  }
}