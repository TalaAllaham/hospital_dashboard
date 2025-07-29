import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/modules/diseases/presentation/controllers/diseases_binding.dart';
import 'package:web_project/modules/diseases/presentation/controllers/diseases_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../../../patients/presentation/components/patient_list_tile.dart';

class DiseaseInfoScreen extends GetView<DiseasesController> {
  const DiseaseInfoScreen({super.key});

  static const name = "/disease_info";
  static final page = GetPage(
    name: name,
    binding: DiseasesBinding(),
    page: () => const DiseaseInfoScreen(),
  );


  @override
  Widget build(BuildContext context) {
    final model = controller.disease;
    return Scaffold(
      body: Row(
        children: [
          const MyDrawer(),
          Expanded(
            flex: 4,
            child: GetBuilder<DiseasesController>(
              builder: (controller) {
                if (model == null) {
                return const Center(child: Text("لا توجد بيانات حالياً"));}
                return Column(
                    children: [
                      MyAppbar(
                        text:
                        "تفاصيل الحالة المرضية ",
                        backButton: IconButton(
                          onPressed: () => Get.back(),
                          icon: Icon(Icons.arrow_forward,
                              size: 5.vmin, color: Colors.white),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 100.vmin,
                          margin: EdgeInsets.all(2.vmin),
                          padding: EdgeInsets.all(2.vmin),
                          decoration: BoxDecoration(
                            color: ConstColors.grey,
                            borderRadius:
                            BorderRadius.all(Radius.circular(3.vmin)),
                            border: Border.all(
                                width: .2.vmin, color: ConstColors.darkBlue),
                          ),
                          child: SingleChildScrollView(
                            child : Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      ListTile(
                                        title:
                                        Text("معلومات المريض :",style: TextStyle(
                                            color: ConstColors.darkBlue,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.bold)),
                                        leading: Icon(Icons.info,size: 4.vmin),
                                      ),
                                      Divider(color: Colors.black38,
                                          endIndent: 4.vmin,
                                          indent: 2.vmin),
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "اسم المريض :",
                                          trailing: "${model.patient!.firstName} ${model.patient!.fatherName} ${model.patient!.lastName} "
                                      ),
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "العنوان :",
                                          trailing: model.patient!.address
                                      ),
                                      PatientListTile(
                                        size: 6.5.spa,
                                        title: "الرقم الوطني :",
                                        trailing:
                                        model.patient!.nationalNumber,
                                      ),
                                      PatientListTile(
                                        size: 6.5.spa,
                                        title: "رقم الموبايل :",
                                        trailing:
                                        model.patient!.phone,
                                      ),
                                      PatientListTile(
                                        size: 6.5.spa,
                                        title: "البريد الإلكتروني :",
                                        trailing:
                                        model.patient!.email,
                                      ),
                                      PatientListTile(
                                        size: 6.5.spa,
                                        title: "رقم للطوارئ :",
                                        trailing:
                                        model.patient!.emergencyNum,
                                      ),
                                      PatientListTile(
                                        size: 6.5.spa,
                                        title: "الحالة :",
                                        trailing:
                                        model.patient!.status,
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: 2.vmin,
                                  height: 80.vmin,
                                  child: VerticalDivider(
                                    width: 2.vmin,
                                    color: Colors.black38,
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    children: [
                                      ListTile(
                                        title:
                                        Text("معلومات الطبيب :",style: TextStyle(
                                            color: ConstColors.darkBlue,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.bold)),
                                        leading: Icon(Icons.info,size: 4.vmin),
                                      ),
                                      Divider(color: Colors.black38,
                                          endIndent: 4.vmin,
                                          indent: 2.vmin),
                                      PatientListTile(
                                        size: 6.5.spa,
                                        title: "عند الطبيب :",
                                        trailing:
                                        "${model.doctor!.firstName} ${model.doctor!.fatherName} ${model.doctor!.lastName}",
                                      ),PatientListTile(
                                        size: 6.5.spa,
                                        title: "الاختصاص :",
                                        trailing: model.specialty!.name,
                                      ),
                                      PatientListTile(
                                        size: 6.5.spa,
                                        title: "رقم الموبايل :",
                                        trailing:
                                        model.doctor!.phone,
                                      ),
                                      PatientListTile(
                                        size: 6.5.spa,
                                        title: "البريد الإلكتروني :",
                                        trailing:
                                        model.doctor!.email,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ]
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}