class ConstApi {

  static const baseUrl= "https://25f6c5d1b044.ngrok-free.app";

  //Auth
  static const login = '/api/admin/login';
  static const logout = '/api/admin/logout';

  //patients
  static const patients = '/api/admin/patients/';
  static const storePatient = '/api/admin/patients/store';
  static String deletePatient(int id) => '/api/admin/patients/delete/$id';
  static String updatePatient(int id) => '/api/admin/patients/update/$id';

  //doctors
  static const doctors = '/api/admin/doctors/';
  static String doctorInfo(int id) => '/api/admin/doctors/$id';
  static const storeDoctor = '/api/admin/doctors/store';
  static String deleteDoctor(int id) => '/api/admin/doctors/delete/$id';
  static String updateDoctor(int id) => '/api/admin/doctors/update/$id';

  //consultations
  static const consultations = '/api/admin/consultations/';
  static String deleteConsultation(int id) => '/api/admin/consultations/delete/$id';

  //appointment requests
  static const appointmentRequests = '/api/admin/appointment-requests/';

  //appointments
  static const appointments = '/api/admin/appointments/';
  static String deleteAppointment(int id) => '/api/admin/appointments/delete/$id';
  static String updateAppointment(int id) => '/api/admin/appointments/update/$id';
  static const storeAppointment = '/api/admin/appointments/store';


  //specialities
  static const specialities = '/api/admin/specialties/';
  static String deleteSpeciality(int id) => '/api/admin/specialties/delete/$id';
  static String updateSpeciality(int id) => '/api/admin/specialties/update/$id';
  static const storeSpeciality = '/api/admin/specialties/store';

  //donors
  static const donors = '/api/admin/donors/';
  static String deleteDonor(int id) => '/api/admin/donors/delete/$id';

  //diseases
  static const diseases = '/api/admin/diseases/';
  static String deleteDisease(int id) => '/api/admin/diseases/delete/$id';
  static String updateDisease(int id) => '/api/admin/diseases/update/$id';

  //donation
  static const donations = '/api/admin/donations';
  static String deleteDonation(int id) => '/api/admin/donations/delete/$id';
  static String acceptDonation(int id) => '/api/admin/donations/$id/accept';
  static String rejectDonation(int id) => '/api/admin/donations/$id/reject';
  static String extraMoney() => '/api/admin/donations/extra-money';

}