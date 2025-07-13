class ConstApi {

  static const baseUrl= 'https://b98a92cb1e13.ngrok-free.app';

  //Auth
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

  //appointment requests
  static const appointmentRequests = '/api/admin/appointment-requests/';

  //appointments
  static const appointments = '/api/admin/appointments/';
  static String deleteAppointment(int id) => '/api/admin/appointments/delete/$id';







}