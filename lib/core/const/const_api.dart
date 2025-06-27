class ConstApi {

 // static const _baseUrl = 'https://b3a1-149-88-18-233.ngrok-free.app';
  static const baseUrl= 'https://73fd-190-2-153-209.ngrok-free.app';

  //Auth
  static const login = '$baseUrl/api/admin/login';
  static const logout = '$baseUrl/api/admin/logout';

  //patient
  static const patients = '$baseUrl/api/admin/patients/';
  static const storePatient = '$baseUrl/api/admin/patients/store';
  static String deletePatient(int id) => '$baseUrl/api/admin/patients/delete/$id';

  //doctor
  static const doctors = '$baseUrl/api/admin/doctors/';
  static const storeDoctor = '$baseUrl/api/admin/doctors/store';
  static String deleteDoctor(int id) => '$baseUrl/api/admin/doctors/delete/$id';



// Donor
  // static const donationDelete = '$_baseUrl';
  // static const donationUpdate = '$_baseUrl';
  // static const donationIndex = '$_baseUrl';
  // static const donationShow = '$_baseUrl';
  // static const donationStore = '$_baseUrl';

}