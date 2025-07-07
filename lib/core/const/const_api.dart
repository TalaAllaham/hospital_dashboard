class ConstApi {

  static const baseUrl= 'https://79ac-190-2-152-225.ngrok-free.app';

  //Authr
  static const login = '/api/admin/login';
  static const logout = '/api/admin/logout';

  //patient
  static const patients = '/api/admin/patients/';
  static String patientInfo(int id) => '/api/admin/patients/$id';
  static const storePatient = '/api/admin/patients/store';
  static String deletePatient(int id) => '/api/admin/patients/delete/$id';
  static String updatePatient(int id) => 'api/admin/patients/update/$id';

  //doctor
  static const doctors = '/api/admin/doctors/';
  static String doctorInfo(int id) => '/api/admin/doctors/$id';
  static const storeDoctor = '/api/admin/doctors/store';
  static String deleteDoctor(int id) => '/api/admin/doctors/delete/$id';
  static String updateDoctor(int id) => '/api/admin/doctors/update/$id';


  //consultations
  static const consultations = '/api/admin/consultations/';
  static String deleteConsultation(int id) => '/api/admin/consultations/delete/$id';


// Donor
  // static const donationDelete = '$_baseUrl';
  // static const donationUpdate = '$_baseUrl';
  // static const donationIndex = '$_baseUrl';
  // static const donationShow = '$_baseUrl';
  // static const donationStore = '$_baseUrl';

}