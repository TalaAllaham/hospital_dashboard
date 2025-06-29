class ConstApi {

  static const baseUrl= 'https://5716-185-132-132-66.ngrok-free.app';

  //Auth
  static const login = '/api/admin/login';
  static const logout = '/api/admin/logout';

  //patient
  static const patients = '/api/admin/patients/';
  static const storePatient = '/api/admin/patients/store';
  static String deletePatient(int id) => '/api/admin/patients/delete/$id';

  //doctor
  static const doctors = '/api/admin/doctors/';
  static const storeDoctor = '/api/admin/doctors/store';
  static String deleteDoctor(int id) => '/api/admin/doctors/delete/$id';



// Donor
  // static const donationDelete = '$_baseUrl';
  // static const donationUpdate = '$_baseUrl';
  // static const donationIndex = '$_baseUrl';
  // static const donationShow = '$_baseUrl';
  // static const donationStore = '$_baseUrl';

}