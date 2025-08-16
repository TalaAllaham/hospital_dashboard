import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/modules/donors_cases/presentation/controllers/donor_cases_binding.dart';
import 'package:web_project/modules/donors_cases/presentation/controllers/donor_cases_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../../../patients/presentation/components/patient_list_tile.dart';

class DonorCasesInfoScreen extends GetView<DonorCasesController> {
  const DonorCasesInfoScreen({super.key});

  static const name = "/donor_info";
  static final page = GetPage(
    name: name,
    binding: DonorCasesBinding(),
    page: () => const DonorCasesInfoScreen(),
  );


  @override
  Widget build(BuildContext context) {
    final model = controller.donation;
    return Scaffold(
      body: Row(
        children: [
          const MyDrawer(),
          Expanded(
            flex: 4,
            child: GetBuilder<DonorCasesController>(
              builder: (controller) {
                if (model == null) {
                  return const Center(child: Text("لا توجد بيانات حالياً"));}
                return Column(
                  children: [
                    MyAppbar(
                      text:
                      "تفاصيل حالة التبرع ",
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
                                           Text("معلومات المتبرع :",style: TextStyle(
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
                                          title: "اسم المتبرع :",
                                          trailing:
                                          "${model.donor!.firstName} ${model.donor!.fatherName} ${model.donor!.lastName}",
                                        ),
                                        PatientListTile(
                                          size: 6.5.spa,
                                          title: "البلد :",
                                          trailing: model.donor!.country
                                        ),
                                        PatientListTile(
                                          size: 6.5.spa,
                                          title: "العنوان :",
                                          trailing: model.donor!.address
                                        ),
                                        PatientListTile(
                                          size: 6.5.spa,
                                          title: "الرقم الوطني :",
                                          trailing:
                                          model.donor!.nationalNumber,
                                        ),
                                        PatientListTile(
                                          size: 6.5.spa,
                                          title: "رقم الموبايل :",
                                          trailing:
                                          model.donor!.phone,
                                        ),
                                        PatientListTile(
                                          size: 6.5.spa,
                                          title: "البريد الإلكتروني:",
                                          trailing:
                                          model.donor!.email,
                                        ),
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
                                            trailing: "${model.disease!.patient!.firstName} ${model.disease!.patient!.fatherName} ${model.disease!.patient!.lastName} "
                                        ),
                                        PatientListTile(
                                            size: 6.5.spa,
                                            title: "العنوان :",
                                            trailing: model.disease!.patient!.address
                                        ),
                                        PatientListTile(
                                          size: 6.5.spa,
                                          title: "الرقم الوطني :",
                                          trailing:
                                          model.disease!.patient!.nationalNumber,
                                        ),
                                        PatientListTile(
                                          size: 6.5.spa,
                                          title: "رقم الموبايل :",
                                          trailing:
                                          model.disease!.patient!.phone,
                                        ),
                                        PatientListTile(
                                          size: 6.5.spa,
                                          title: "البريد الإلكتروني :",
                                          trailing:
                                          model.disease!.patient!.email,
                                        ),
                                        PatientListTile(
                                          size: 6.5.spa,
                                          title: "رقم للطوارئ :",
                                          trailing:
                                          model.disease!.patient!.emergencyNum,
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 2.vmin,
                                    height: 100.vmin,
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
                                              Text("معلومات الحالة المرضية :",style: TextStyle(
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
                                                title: "الحالة المرضية :",
                                                trailing: model.disease!.patientStatus!
                                            ),
                                            PatientListTile(
                                                size: 6.5.spa,
                                                title: "المبلغ المتاح :",
                                                trailing: model.disease!.availableMoney!.toString()
                                            ),
                                            PatientListTile(
                                                size: 6.5.spa,
                                                title: "المبلغ المطلوب :",
                                                trailing: model.disease!.neededAmount!.toString()
                                            ),
                                            PatientListTile(
                                              size: 6.5.spa,
                                              title: "المبلغ المجمع :",
                                              trailing: model.disease!.collectedAmount!.toString(),
                                            ),
                                            PatientListTile(
                                              size: 6.5.spa,
                                              title: "درجة الخطورة :",
                                              trailing: model.disease!.urgencyLevel!,
                                            ),
                                            PatientListTile(
                                              size: 6.5.spa,
                                              title: "الوقت النهائي :",
                                              trailing: DateFormat('d/M/y').format(DateTime.parse(model.disease!.finalTime!.split("T").first))),
                                            PatientListTile(
                                              size: 6.5.spa,
                                              title: "حالة الحالة المرضية :",
                                              trailing: model.disease!.donationStatus! == "completed" ? "اكتملت" : "في الإنتظار"),
                                          ])),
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