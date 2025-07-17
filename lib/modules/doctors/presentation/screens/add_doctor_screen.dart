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
            init: DoctorsController(),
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
                                          onChanged: (val) => controller.genderCont.text = val,
                                        ),
                                        PatientTextField(label: "تاريخ الميلاد", controller: controller.birthDateCont),
                                        PatientTextField(label: "الرقم الوطني", controller: controller.nationalNumberCont),
                                        PatientTextField(label: "العنوان", controller: controller.addressCont),
                                        PatientTextField(label: "رقم الموبايل", controller: controller.phoneCont),
                                        PatientTextField(label: "البريد الإلكتروني", controller: controller.emailCont),
                                        PatientTextField(label: "كلمة المرور", controller: controller.passwordCont),
                                        PatientTextField(label: "تأكيد كلمة المرور", controller: controller.confirmPasswordCont),
                                        PatientTextField(label: "رقم الرخصة", controller: controller.licenseNumberCont),
                                        PatientTextField(label: "سنوات الخبرة", controller: controller.experienceYearsCont),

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
                                         PatientTextField(label: "تكلفة الموعد", controller: controller.meetCostCont),
                                        PatientTextField(label: "نبذة", controller: controller.bioCont),
                                        PatientTextField(
                                          label: "عدد المناوبات",
                                          controller: controller.shiftsCountCont,
                                          onChanged: (val) {
                                            controller.updateShiftsList();
                                          },
                                        ),
                                        Obx(() => ListView.builder(
                                          shrinkWrap: true,
                                          physics: NeverScrollableScrollPhysics(),
                                          itemCount: controller.shifts.length??0,
                                          itemBuilder: (context, index) {
                                            final shift = controller.shifts[index];
                                            return Padding(
                                              padding: EdgeInsets.symmetric(vertical: 1.vmin),
                                              child: Container(
                                                padding: EdgeInsets.all(2.vmin),
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius: BorderRadius.circular(2.vmin),
                                                  border: Border.all(color: ConstColors.darkBlue),
                                                ),
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    MyDropdown(
                                                      label: "اليوم",
                                                      list: controller.daysOfWeek.map((e) => e['name'] as String).toList(),
                                                      onChanged: (val) {
                                                        final day = controller.daysOfWeek.firstWhere((e) => e['name'] == val);
                                                        shift.dayId = day['id'] as int;
                                                      },
                                                    ),
                                                    SizedBox(height: 1.vmin),
                                                    PatientTextField(
                                                      label: "من",
                                                      controller: TextEditingController(text: shift.from ?? ''),
                                                      onChanged: (val) {shift.from = val;

                                                        print(shift.from);} ,

                                                    ),
                                                    SizedBox(height: 1.vmin),
                                                    PatientTextField(
                                                      label: "إلى",
                                                      controller: TextEditingController(text: shift.to ?? ''),
                                                      onChanged: (val) => shift.to = val,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          },
                                        )),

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
