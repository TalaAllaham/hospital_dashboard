import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/modules/patients/data/model/patient_model.dart';
import 'package:web_project/modules/patients/presentation/controllers/patients/patients_binding.dart';
import 'package:web_project/modules/patients/presentation/controllers/patients/patients_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../components/patient_list_tile.dart';
import '../controllers/patients/patient_info_binding.dart';

class PatientInfoScreen extends GetView<PatientsController> {
  const PatientInfoScreen({super.key});

  static const name = "/patientinfo";
  static final page = GetPage(
    name: name,
    binding: PatientInfoBinding(),
    page: () => const PatientInfoScreen(),
  );



  @override
  Widget build(BuildContext context) {
     var model = controller.patient!;
    // if (model == null) {
    //   return Scaffold(
    //     body: Center(child: Text("لا توجد معلومات للمريض")),
    //   );
    // }

   List<String> fullName = [
     model.firstName,
     model.fatherName,
     model.lastName,
   ];
    return Scaffold(
       body: Row(
        children: [
          MyDrawer(),
          Expanded(
            flex: 4,
            child: Column(
              children: [
                MyAppbar(text: " ",
                backButton: IconButton(
                onPressed: () => Get.back(),
                icon: Icon(Icons.arrow_forward,size: 5.vmin,color: Colors.white,))
            ),
                Expanded(
                  child: Container(
                    height: double.infinity,
                    margin: EdgeInsets.all(2.vmin),
                    padding: EdgeInsets.all(2.vmin),
                    decoration: BoxDecoration(
                      color: ConstColors.grey,
                      borderRadius: BorderRadius.all(Radius.circular(3.vmin)),
                      border: Border.all(width: .2.vmin, color: ConstColors.darkBlue),
                    ),
                 child : SingleChildScrollView(
                  child: Column(
                  children: [
                    ListTile(
                    title: Text( fullName.toString(), style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 6.5.spa)),
                    leading: CircleAvatar(
                      backgroundColor: ConstColors.darkBlue,
                      child: Icon(Icons.person,
                          color: Colors.white, size: 5.vmin),
                    ),
                  ),
                    Divider(
                      color: Colors.black,
                      indent: 2.vmin,
                      endIndent: 3.vmin,
                    ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            PatientListTile(
                                size: 6.5.spa,
                                title: "الجنس :",
                                trailing: model.gender),
                              PatientListTile(
                                  size: 6.5.spa,
                                  title: "تاريخ الميلاد :",
                                  trailing: model.birthDate),
                              PatientListTile(
                                  size: 6.5.spa,
                                  title: "الرقم الوطني :",
                                  trailing: model.nationalNumber),
                              PatientListTile(
                                  size: 6.5.spa,
                                  title: "العنوان :",
                                  trailing: model.address),
                              PatientListTile(
                                  size: 6.5.spa,
                                  title: "رقم الموبايل :",
                                  trailing: model.phone),
                              PatientListTile(
                                  size: 6.5.spa,
                                  title: "البريد الإلكتروني :",
                                  trailing: model.email),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 2.vmin,
                        height: 100.vmin,
                        child:
                        VerticalDivider(
                          width: 2.vmin,
                          color: Colors.black,
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                          PatientListTile(
                          size: 6.5.spa,
                          title: "الحالة الاجتماعية :",
                          trailing: model.socialStatus),
                          PatientListTile(
                          size: 6.5.spa,
                          title: "رقم للطوارىء :",
                          trailing: model.emergencyNum),
                          PatientListTile(
                              size: 6.5.spa,
                          title: "شركة التأمين :",
                          trailing: model.insuranceCompany),
                          PatientListTile(
                          size: 6.5.spa,
                          title: "رقم التأمين :",
                          trailing: model.insuranceNum),
                          PatientListTile(
                          size: 6.5.spa,
                          title: "مدخن :",
                          trailing: model.smoker.toString()),
                          PatientListTile(
                              size: 6.5.spa,
                          title: "حامل :",
                          trailing: model.pregnant.toString()),
                          PatientListTile(
                          size: 6.5.spa,
                          title: "زمرة الدم :",
                          trailing: model.bloodType),
                          PatientListTile(
                          size: 6.5.spa,
                          title: "أمراض وراثية :",
                          trailing: model.geneticDiseases),
                          PatientListTile(
                              size: 6.5.spa,
                          title: "أمراض مزمنة :",
                          trailing: model.chronicDiseases),
                          PatientListTile(
                              size: 6.5.spa,
                          title: "مادة تحسسية :",
                          trailing: model.drugAllergy),
                          PatientListTile(
                              size: 6.5.spa,
                          title: "عمليات سابقة :",
                          trailing: model.lastOperations),
                          PatientListTile(
                              size: 6.5.spa,
                          title: "أدوية حالية :",
                          trailing: model.presentMedicines),
                          PatientListTile(
                              size: 6.5.spa,
                          title: "الحالة :",
                          trailing: model.status),
                          ],
                        ),
                      ),
                    ],
                  ),
                          ],
                        ),
                      ),
                  ),
                ),
              ],
            )),
        ],
      ),
    );
  }
}
