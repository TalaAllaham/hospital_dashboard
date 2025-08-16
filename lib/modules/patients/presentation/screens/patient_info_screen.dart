import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/modules/patients/presentation/controllers/patients/patients_binding.dart';
import 'package:web_project/modules/patients/presentation/controllers/patients/patients_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/formate_date.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../components/patient_list_tile.dart';

class PatientInfoScreen extends GetView<PatientsController> {
  const PatientInfoScreen({super.key});

  static const name = "/patientinfo";
  static final page = GetPage(
    name: name,
    binding: PatientsBinding(),
    page: () => const PatientInfoScreen(),
  );

  @override
  Widget build(BuildContext context) {
    var model = controller.patient;
    return Scaffold(
       body: Row(
        children: [
          MyDrawer(),
          model == null
              ? const Expanded(
            child: Center(child: Text("لا توجد بيانات حالياً")),
          )
          : Expanded(
            flex: 4,
            child: Column(
              children: [
                MyAppbar(text:"${model.firstName} ${model.fatherName} ${model.lastName}",
                backButton: IconButton(
                onPressed: () => Get.back(),
                icon: Icon(Icons.arrow_forward,size: 5.vmin,color: Colors.white,))
            ),
                Expanded(
                  child: Container(
                    height: 100.vmin,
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
                    title: Text("${model.firstName} ${model.fatherName} ${model.lastName}",
                        style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 6.5.spa)),
                    leading: Icon(Icons.person,
                        color: ConstColors.darkBlue, size: 5.5.vmin),
                  ),
                    Divider(
                      color: Colors.black38,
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
                                trailing: model.gender == "male" ? "ذكر" : "أنثى"),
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
                                  title: "رقم الهاتف :",
                                  trailing: model.phone),
                            PatientListTile(
                                  size: 6.5.spa,
                                  title: "البريد الإلكتروني :",
                                  trailing: model.email),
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
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 2.vmin,
                        height: 70.vmin,
                        child:
                        VerticalDivider(
                          width: 2.vmin,
                          color: Colors.black38,
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                          PatientListTile(
                              size: 6.5.spa,
                          title: "مدخن :",
                          trailing: model.smoker.toString() == 0 ? "نعم" : "لا"),
                          model.gender == "male" ?
                          SizedBox() :
                          PatientListTile(
                              size: 6.5.spa,
                          title: "حامل :",
                          trailing: model.pregnant.toString() == 0 ? "نعم" : "لا"  ),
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
                          title: "تاريخ الإضافة :",
                          trailing: formatDate(
                            DateTime.parse(model.createdAt).subtract(const Duration(hours: 9)).toString())),
                          PatientListTile(
                              size: 6.5.spa,
                          title: "تاريخ التعديل :",
                          trailing: formatDate(
                            DateTime.parse(model.updatedAt).subtract(const Duration(hours: 9)).toString())),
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