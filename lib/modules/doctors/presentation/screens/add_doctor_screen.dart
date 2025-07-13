import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/app_button.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/core/core_component/my_snackbar.dart';
import 'package:web_project/modules/doctors/presentation/controllers/doctors_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../../../../core/core_component/my_dropdown.dart';
import '../../../patients/presentation/components/patient_text_field.dart';

class AddDoctorScreen extends GetView<DoctorsController> {
  const AddDoctorScreen({super.key});

  static const name = "/adddoctor";
  static final page = GetPage(
    name: name,
    page: () => const AddDoctorScreen(),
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
                  MyAppbar(text: "إضافة طبيب جديد",
                  backButton: IconButton(
                      onPressed: () async {
                        Get.back();
                        controller.clearAllFields();
                        await controller.doctors();
                      },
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
                                   controller.imageBytes == null
                                      ? Icon(
                                    Icons.person,
                                    size: 15.vmin,
                                    color: Colors.white,
                                  )
                                      : ClipOval(
                                    child: Image.memory(
                                      controller.imageBytes!,
                                      width: 20.vmin,
                                      height: 20.vmin,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: CircleAvatar(
                                      backgroundColor: Colors.white,
                                      child: IconButton(
                                        onPressed: () {

controller.pickImage();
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
                                          onChanged: (val) => controller.genderCont.value = val,
                                        ),
                                        PatientTextField(label: "تاريخ الميلاد", controller: controller.birthDateCont),
                                        PatientTextField(label: "الرقم الوطني", controller: controller.nationalNumberCont),
                                        PatientTextField(label: "العنوان", controller: controller.addressCont),
                                        PatientTextField(label: "رقم الموبايل", controller: controller.phoneCont),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 5.vmin,
                                    height: 130.vmin,
                                    child: VerticalDivider(width: 2.vmin, color: Colors.black),
                                  ),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        PatientTextField(label: "البريد الإلكتروني", controller: controller.emailCont),
                                        PatientTextField(label: "كلمة المرور", controller: controller.passwordCont),
                                        PatientTextField(label: "تأكيد كلمة المرور", controller: controller.confirmPasswordCont),
                                        PatientTextField(label: "رقم الرخصة", controller: controller.licenseNumberCont),
                                        PatientTextField(label: "سنوات الخبرة", controller: controller.experienceYearsCont),
                                        PatientTextField(label: "تكلفة الموعد", controller: controller.meetCostCont),
                                        PatientTextField(label: "نبذة", controller: controller.bioCont),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                                height: 3.vmin),
                            AppButton(
                                text: "حفظ",
                                onTap: () async{
                                controller.isLoadingDoctor = true;
                                controller.update();
                                await controller.storeDoctor();
                                controller.isLoadingDoctor = false;
                                controller.update();
                                },
                                width: 20.vmin
                            )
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
