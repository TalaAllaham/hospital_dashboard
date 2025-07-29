import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/modules/doctors/presentation/controllers/doctors_binding.dart';
import 'package:web_project/modules/doctors/presentation/controllers/doctors_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/formate_date.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../../../patients/presentation/components/patient_list_tile.dart';
import '../../../../core/core_component/my_appbar.dart';

class DoctorInfoScreen extends GetView<DoctorsController> {
  const DoctorInfoScreen({super.key});

  static const name = "/doctorinfo";
  static final page = GetPage(
    name: name,
    page: () => const DoctorInfoScreen(),
    binding:  DoctorsBinding()
  );

  @override
  Widget build(BuildContext context) {
    var model = controller.doctor;
    return Scaffold(
      body: Row(
        children: [
          MyDrawer(),
          model == null
              ? const Expanded(
            child: Center(child: Text("لا توجد بيانات حالياً")),
          )
          :
          Expanded(
              flex: 4,
              child: Column(
                children: [
                  MyAppbar(text: "${model.firstName} ${model.fatherName} ${model.lastName}",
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
                        border:
                            Border.all(width: .2.vmin, color: ConstColors.darkBlue),
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            ListTile(
                              title: Text( "${model.firstName} ${model.fatherName} ${model.lastName}",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 6.5.spa)),
                              leading:
                              model.imageUrl == null
                                  ? Icon(
                                Icons.person,
                                size: 5.vmin,
                                color: Colors.white,
                              )
                                  : Image.network(model.imageUrl!,headers: {
                                'ngrok-skip-browser-warning': 'true',
                                "Access-Control-Allow-Origin": "*"
                              },)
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
                                          title: "الاختصاص :",
                                          trailing: model.specialty.name),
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
                                          title: "رقم الموبايل :",
                                          trailing: model.phone),
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "البريد الإلكتروني :",
                                          trailing: model.email),
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "رقم الرخصة :",
                                          trailing: model.licenseNumber),
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "تاريخ الإضافة :",
                                          trailing: formatDate(model.createdAt)),
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "تاريخ التعديل :",
                                          trailing: formatDate(model.updatedAt)),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: 2.vmin,
                                  height: 100.vmin,
                                  child: VerticalDivider(
                                    width: 2.vmin,
                                    color: Colors.black,
                                  ),
                                ),
                                Expanded(
                                  child: controller.shifts.isEmpty
                                      ? Center(child: Text("لا توجد مناوبات"))
                                      : ListView.builder(
                                    itemCount: controller.shifts.length,
                                    itemBuilder: (context, index) {
                                      final shift = controller.shifts[index];
                                      return Card(
                                        margin: EdgeInsets.symmetric(vertical: 1.vmin),
                                        child: Padding(
                                          padding: EdgeInsets.all(1.vmin),
                                          child: Column(
                                            children: [
                                              PatientListTile(
                                                title: "اليوم :",
                                                trailing: shift.dayId.toString(),
                                              ),
                                              PatientListTile(
                                                title: "من الساعة :",
                                                trailing: shift.from.toString(),
                                              ),
                                              PatientListTile(
                                                title: "إلى الساعة :",
                                                trailing: shift.to.toString(),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                )
                              ],
                            ),
                        ]),
                      ),
                    ))]),
                  ),
                ],
              ));
  }
}
