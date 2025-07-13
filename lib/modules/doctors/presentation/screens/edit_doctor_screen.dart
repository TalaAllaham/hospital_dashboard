import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/app_button.dart';
import 'package:web_project/modules/doctors/presentation/controllers/doctors_controller.dart';
import 'package:web_project/modules/patients/presentation/components/patient_text_field.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_drawer.dart';
import 'package:web_project/core/core_component/my_appbar.dart';

import '../../../../core/core_component/my_dropdown.dart';

class EditDoctorScreen extends GetView<DoctorsController> {
  const EditDoctorScreen({super.key});

  static const name = "/editdoctor";
  static final page = GetPage(
    name: name,
    page: () => const EditDoctorScreen(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          MyDrawer(),
          GetBuilder<DoctorsController>(
            builder: (controller) =>
            Expanded(
              flex: 4,
              child: Column(
                children: [
                  MyAppbar(text: "تعديل معلومات الطبيب",
                  backButton: IconButton(
                  onPressed: () => Get.back(),
                  icon: Icon(Icons.arrow_forward,size: 5.vmin,color: Colors.white,))
              ),
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.all(2.vmin),
                      padding: EdgeInsets.all(2.vmin),
                      decoration: BoxDecoration(
                        color: ConstColors.grey,
                        borderRadius: BorderRadius.all(Radius.circular(3.vmin)),
                        border: Border.all(width: .2.vmin, color: ConstColors.darkBlue),
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: 10.vmin,
                              backgroundColor: ConstColors.darkBlue,
                              child: Stack(
                                children: [
                                  Icon(
                                    Icons.person,
                                    size: 15.vmin,
                                    color: Colors.white,
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: CircleAvatar(
                                      backgroundColor: Colors.white,
                                      child: IconButton(
                                        onPressed: () {
                                          controller.imageCont;
                                        },
                                        icon: Icon(
                                          Icons.camera_alt,
                                          color: ConstColors.darkBlue,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 3.vmin),
                            Padding(
                              padding: EdgeInsets.all(2.vmin),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      children: [
                                        PatientTextField(label: "الاسم الأول", controller: controller.firstNameCont),
                                        PatientTextField(label: "اسم الأب", controller: controller.fatherNameCont),
                                        PatientTextField(label: "الكنية", controller: controller.lastNameCont),
                                        MyDropdown(
                                          list: ["ذكر", "أنثى"],
                                          label: "الجنس",
                                          hint: controller.genderCont.text,
                                          onChanged: (val) => controller.genderCont.value = val,
                                        ),
                                        PatientTextField(label: "تاريخ الميلاد", controller: controller.birthDateCont),
                                        PatientTextField(label: "الرقم الوطني", controller: controller.nationalNumberCont),
                                        PatientTextField(label: "العنوان", controller: controller.addressCont),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 5.vmin,
                                    height: 130.vmin,
                                    child: VerticalDivider(
                                      width: 2.vmin,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                        children: [
                                          PatientTextField(label: "رقم الموبايل", controller: controller.phoneCont),
                                          PatientTextField(label: "البريد الإلكتروني", controller: controller.emailCont),
                                          PatientTextField(label: "رقم الرخصة", controller: controller.licenseNumberCont),
                                          PatientTextField(label: "سنوات الخبرة", controller: controller.experienceYearsCont),
                                          PatientTextField(label: "تكلفة الموعد", controller: controller.meetCostCont),
                                          PatientTextField(label: "نبذة", controller: controller.bioCont),
                                    ]),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 3.vmin),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppButton(
                                  text: "حفظ",
                                  onTap: () async{
                                    await controller.doctorUpdate(controller.doctor!.id);
                                  },
                                  width: 18.vmin,
                                ),
                                SizedBox(width: 4.vmin),
                                AppButton(
                                  text: "إلغاء",
                                  onTap: () => Get.back(),
                                  width: 18.vmin,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
