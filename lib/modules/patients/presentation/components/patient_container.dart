import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_popup.dart';
import 'package:web_project/modules/patients/presentation/components/patient_list_tile.dart';
import 'package:web_project/modules/patients/presentation/screens/edit_patient_screen.dart';
import 'package:web_project/modules/patients/presentation/screens/patient_info_screen.dart';
import '../../../../core/const/colors.dart';
import '../../data/model/patient_model.dart';
import '../controllers/patients/patients_controller.dart';

class PatientContainer extends GetView<PatientsController> {
  const PatientContainer({super.key,required this.patient});

  final Patient patient;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      hoverColor: ConstColors.grey,
      borderRadius: BorderRadius.circular(3.vmin),
      onTap: () {
        controller.patient = patient;
        Get.toNamed(PatientInfoScreen.name,arguments: patient);
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 1.5.vmin, vertical: 1.5.vmin),
        padding: EdgeInsets.symmetric(horizontal : 0.05.vmin,vertical: 2.vmin),
        decoration: BoxDecoration(
          color: ConstColors.grey,
          borderRadius: BorderRadius.all(Radius.circular(3.vmin)),
          border: Border.all(width: .2.vmin, color: ConstColors.darkBlue),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ListTile(
                title: Text(
                  "${patient.firstName} ${patient.fatherName} ${patient.lastName}",
                  style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12.sp),
                ),
                leading: CircleAvatar(
                  child: Icon(
                    Icons.person,
                    color: Colors.white,
                    size: 3.8.vmin,
                  ),
                  backgroundColor: ConstColors.darkBlue,
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.grey.shade400,
                      child: IconButton(
                        onPressed: () {
                          controller.patient=patient;
                          Get.toNamed(PatientInfoScreen.name);
                        } ,
                        icon: Icon(
                          Icons.remove_red_eye,
                          color: Colors.black38,
                          size: 3.5.vmin,
                        ),
                      ),
                    ),
                    SizedBox(width: 1.5.vmin),
                    CircleAvatar(
                      backgroundColor: Colors.grey.shade400,
                      child: IconButton(
                        onPressed: () {
                          final controller=Get.find<PatientsController>();
                          controller.initData(
                            pass: patient.pass,
                              confpass: patient.confpass,
                              firstName: patient.firstName,
                              fatherName: patient.fatherName,
                              lastName: patient.lastName,
                              gender: patient.gender,
                              birthDate: patient.birthDate,
                              nationalNumber: patient.nationalNumber,
                              address: patient.address,
                              phone: patient.phone,
                              email: patient.email,
                              socialStatus: patient.socialStatus,
                              emergencyNum: patient.emergencyNum,
                              insuranceCompany: patient.insuranceCompany,
                              insuranceNum: patient.insuranceNum,
                              smoker: patient.smoker.toString(),
                              pregnant: patient.pregnant.toString(),
                              bloodType: patient.bloodType,
                              geneticDiseases: patient.geneticDiseases,
                              chronicDiseases: patient.chronicDiseases,
                              drugAllergy: patient.drugAllergy,
                              lastOperations: patient.lastOperations,
                              presentMedicines: patient.presentMedicines,
                              status: patient.status,
                          );
                          controller.patient = patient;
                          Get.toNamed(EditPatientScreen.name,arguments: patient);
                        } ,
                        icon: Icon(
                          Icons.edit,
                          color: Colors.green,
                          size: 3.5.vmin,
                        ),
                      ),
                    ),
                    SizedBox(width: 1.5.vmin),
                    CircleAvatar(
                      backgroundColor: Colors.grey.shade400,
                      child: IconButton(
                        onPressed: () {
                         showDialog(
                        context: Get.context!,
                        builder: (_) => MyPopup3<PatientsController>(
                        message: "هل أنت متأكد من حذف المريض ؟",
                        onTap: () => controller.deletePatient(patient.id)));},
                        icon: Icon(
                          Icons.delete,
                          color: ConstColors.red,
                          size: 3.5.vmin,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                color: Colors.black,
                indent: 2.vmin,
                endIndent: 3.vmin,
              ),
              // PatientListTile(
              //   title: "الجنس :",
              //   trailing: patient.gender,
              // ),
              PatientListTile(
                title: "تاريخ الميلاد :",
                trailing: patient.birthDate,
              ),
              PatientListTile(
                title: "العنوان :",
                trailing: patient.address,
              ),
              PatientListTile(
                title: "الرقم الوطني :",
                trailing: patient.nationalNumber,
              ),
              PatientListTile(
                title: "رقم الهاتف :",
                trailing: patient.phone,
              ),
              PatientListTile(
                title: "البريد الإلكتروني :",
                trailing: patient.email,
              ),
              PatientListTile(
                title: "تاريخ الإضافة :",
                trailing: patient.createdAt,
              ),
              PatientListTile(
                title: "الحالة :",
                trailing: patient.status,
              ),
            ],
          ),
        ),
      ),
    );
  }
}