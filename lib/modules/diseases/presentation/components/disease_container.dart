import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/modules/diseases/data/diseases_model.dart';
import 'package:web_project/modules/diseases/presentation/components/disease_popup.dart';
import 'package:web_project/modules/diseases/presentation/controllers/diseases_controller.dart';
import 'package:web_project/modules/diseases/presentation/screens/disease_info_screen.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/formate_date.dart';
import '../../../../core/core_component/my_popup.dart';
import '../../../patients/presentation/components/patient_list_tile.dart';

class DiseaseContainer extends GetView<DiseasesController> {
  const DiseaseContainer({super.key, required this.disease});

  final Diseases disease;


  @override
  Widget build(BuildContext context) {
    return InkWell(
      hoverColor: ConstColors.grey,
      borderRadius: BorderRadius.circular(3.vmin),
      onTap: () {
        controller.disease = disease;
        Get.toNamed(DiseaseInfoScreen.name,arguments: {"disease" : disease});
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 2.vmin, vertical: 3.vmin),
        width: double.infinity,
        decoration: BoxDecoration(
          color: ConstColors.grey,
        borderRadius: BorderRadius.circular(3.vmin),
          border: Border.all(width: .2.vmin, color: ConstColors.darkBlue),
        ),
        child: SingleChildScrollView(
          child: GetBuilder<DiseasesController>(
            builder: (controller) {
              return Column(
                children: [
                  SizedBox(height: 1.vmin),
                  ListTile(
                    title: Text(
                      "${disease.patient?.firstName ?? ''} ${disease.patient?.fatherName ?? ''} ${disease.patient?.lastName ?? ''}",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    leading: CircleAvatar(
                      backgroundColor: Colors.grey.shade400,
                      child: Icon(Icons.person, color: ConstColors.darkBlue, size: 4.5.vmin),
                    ),
                    subtitle: Text(disease.specialty?.name ?? ''),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _iconButton(icon: Icons.remove_red_eye, color: Colors.black38,
                            onPressed: () {
                          controller.disease = disease;
                          Get.toNamed(DiseaseInfoScreen.name , arguments: {"disease" : disease});
                            }),
                        SizedBox(width: 1.5.vmin),
                        _iconButton(icon: Icons.edit, color: Colors.green,
                            onPressed: () {
                          controller.initData(
                               neededAmount: disease.neededAmount.toString(),
                               donationStatus: disease.donationStatus.toString(),
                               isShown: disease.isShown == 0  ? "نعم" : "لا");
                          controller.disease = disease;
                          showDialog(
                            context: context,
                            builder: (_) =>
                            DiseasePopup(
                            onTap: () {
                              if(controller.formKey.currentState!.validate()) {
                                controller.diseaseUpdate(disease.id!);
                              }}
                              ));
                            },
                        ),
                        SizedBox(width: 1.5.vmin),
                        _iconButton(
                          icon: Icons.delete,
                          color: ConstColors.red,
                          onPressed: () {
                            showDialog(
                              context: Get.context!,
                              builder: (_) => MyPopup3<DiseasesController>(
                                message: "هل أنت متأكد من حذف الحالة ؟",
                                onTap: () => controller.deleteDisease(disease.id!),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  Divider(indent: 2.vmin, endIndent: 2.vmin, color: Colors.black),
                  PatientListTile(title: "الحالة المرضية :", trailing: disease.patientStatus ?? ''),
                  PatientListTile(
                    title: "عند الطبيب :",
                    trailing:
                    "${disease.doctor?.firstName ?? ''} ${disease.doctor?.fatherName ?? ''} ${disease.doctor?.lastName ?? ''}",
                  ),
                  PatientListTile(title: "المبلغ المتاح :", trailing: "${disease.availableMoney ?? 0} ل.س"),
                  PatientListTile(title: "المبلغ المطلوب :", trailing: "${disease.neededAmount ?? 0} ل.س"),
                  PatientListTile(title: "المبلغ المجمع :", trailing: "${disease.collectedAmount ?? 0} ل.س"),
                  PatientListTile(title: "الوقت النهائي :", trailing: DateFormat('d/M/y').format(DateTime.parse(disease.finalTime!.split("T").first))),
                  PatientListTile(
                      title: "حالة الحالة المرضية :",
                      trailing: disease.donationStatus.toString() == "completed" ? "اكتملت" : "في الإنتظار",
                      leading: disease.donationStatus.toString() == "completed" ? Icon(Icons.check_box,color: Colors.green,size: 3.8.vmin,) : null,
                  ),
                  PatientListTile(title: "تاريخ الإضافة :", trailing: formatDate(
              DateTime.parse(disease.createdAt!).subtract(const Duration(hours: 3)).toString(),
              )),
                  Container(
                      margin: EdgeInsets.symmetric(horizontal:1.vmin),
                      color: getUrgencyColor(),
                      child: PatientListTile(title: "درجة الخطورة :", trailing: disease.urgencyLevel!)),
                  PatientListTile(title: "الحالة مرئية :", trailing: disease.isShown == 0 ? "لا" : "نعم"),
                ],
              );
            }
          ),
        ),
      ),
    );
  }

  Widget _iconButton({
    required IconData icon,
    required Color color,
    required void Function() onPressed,
  }) {
    return CircleAvatar(
      backgroundColor: Colors.grey.shade400,
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, color: color, size: 3.5.vmin),
      ),
    );
  }
  Color getUrgencyColor() {
    final level = disease.urgencyLevel;
    switch(level) {
      case 'high':
        return Colors.red.shade200;
      case 'low':
        return Colors.green.shade200;
      default :
      return Colors.yellow.shade100;
    }
  }

}


