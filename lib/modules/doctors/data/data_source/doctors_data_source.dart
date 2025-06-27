import 'package:web_project/core/const/const_api.dart';
import '../../../../core/network/network_helper.dart';
import '../model/doctors_model.dart';

class DoctorsDataSource {
  static Future<List<Doctor>> getAllDoctors() async {
    var response = await NetworkHelper().get(ConstApi.doctors);
    List data = response.data['data'];
    List<Doctor> doctors = data.map((e) => Doctor.fromJson(e)).toList();
   // log(response.data.length.toString());
    //log(jsonEncode(response.data));
    return doctors;
  }

  static Future<void> storeDoctor(Map<String,dynamic> doctorData) async {
    await NetworkHelper().post(ConstApi.storeDoctor,
        body: doctorData
    );
  }

  static Future<void> deleteDoctor({required int id}) async =>
  await NetworkHelper().delete(
       ConstApi.deleteDoctor(id)
   );
  }
