import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/app_button.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/modules/doctors/presentation/controllers/doctors_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../../../../core/core_component/my_dropdown.dart';
import '../../../appointments/presentation/components/app_drop_down.dart';
import '../../../patients/presentation/components/patient_text_field.dart';

class EditDoctorScreen extends GetView<DoctorsController> {
  const EditDoctorScreen({super.key});

  static const name = "/edit1doctor";
  static final page = GetPage(
    name: name,
    page: () => const EditDoctorScreen(),
  );

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    return Scaffold(
      body: Row(
        children: [
          MyDrawer(),
          GetBuilder<DoctorsController>(
            init: DoctorsController(),
            initState: (state) {
              WidgetsBinding.instance.addPostFrameCallback((_){
                controller.GetData();
              });},
            builder: (controller) => Expanded(
              flex: 4,
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    MyAppbar(
                      text: "تعديل معلومات الطبيب",
                      backButton: IconButton(
                        onPressed: () {
                          Get.back();
                          controller.clearAllFields();},
                        icon: Icon(Icons.arrow_forward, size: 5.vmin, color: Colors.white),
                      ),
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
                                        ? Icon(Icons.person, size: 15.vmin, color: Colors.white)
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
                                          icon: Icon(Icons.camera_alt, color: ConstColors.darkBlue),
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
                                          PatientTextField(
                                            label: "الاسم الأول",
                                            controller: controller.firstNameCont,
                                            validator: (val) => val!.isEmpty ? "هذا الحقل مطلوب" : null,
                                          ),
                                          PatientTextField(
                                            label: "اسم الأب",
                                            controller: controller.fatherNameCont,
                                            validator: (val) => val!.isEmpty ? "هذا الحقل مطلوب" : null,
                                          ),
                                          PatientTextField(
                                            label: "الكنية",
                                            controller: controller.lastNameCont,
                                            validator: (val) => val!.isEmpty ? "هذا الحقل مطلوب" : null,
                                          ),
                                          MyDropdown(
                                            hint: controller.genderCont.text == "male" ? "ذكر" : "أنثى",
                                            list: ["ذكر", "أنثى"],
                                            label: "الجنس",
                                            onChanged: (val) => controller.genderCont.text = val,
                                          ),
                                          PatientTextField(
                                            label: "تاريخ الميلاد",
                                            controller: controller.birthDateCont,
                                            validator: (val) => val!.isEmpty ? "هذا الحقل مطلوب" : null,
                                          ),
                                          PatientTextField(
                                            label: "الرقم الوطني",
                                            controller: controller.nationalNumberCont,
                                            validator: (val) => val!.isEmpty ? "هذا الحقل مطلوب" : null,
                                          ),
                                          PatientTextField(
                                            label: "العنوان",
                                            controller: controller.addressCont,
                                            validator: (val) => val!.isEmpty ? "هذا الحقل مطلوب" : null,
                                          ),
                                          PatientTextField(
                                            label: "رقم الموبايل",
                                            controller: controller.phoneCont,
                                            validator: (val) => val!.isEmpty ? "هذا الحقل مطلوب" : null,
                                          ),
                                          AppDropdown(
                                            label: "الاختصاص",
                                            hint: controller.specialityCont.text,
                                            items: controller.specialityItems,
                                            value: controller.selectedSpecialityId,
                                            onChanged: (value) {
                                              controller.selectedSpecialityId = value;
                                              controller.update();
                                            },
                                          ),
                                          PatientTextField(
                                            label: "البريد الإلكتروني",
                                            controller: controller.emailCont,
                                            validator: (val) {
                                              if (val!.isEmpty) return "هذا الحقل مطلوب";
                                              if (! val.isEmail) return "النص غير صالح";
                                              return null;
                                            },
                                          ),
                                          PatientTextField(
                                            label: "رقم الرخصة",
                                            controller: controller.licenseNumberCont,
                                            validator: (val) => val!.isEmpty ? "هذا الحقل مطلوب" : null,
                                          ),
                                          PatientTextField(
                                            label: "سنوات الخبرة",
                                            controller: controller.experienceYearsCont,
                                            validator: (val) => val!.isEmpty ? "هذا الحقل مطلوب" : null,
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 5.vmin,
                                      height: 200.vmin,
                                      child: VerticalDivider(width: 2.vmin, color: Colors.black),
                                    ),
                                    Expanded(
                                      child: Column(
                                        children: [
                                          PatientTextField(
                                            label: "تكلفة الموعد",
                                            controller: controller.meetCostCont,
                                            validator: (val) => val!.isEmpty ? "هذا الحقل مطلوب" : null,
                                          ),
                                          PatientTextField(
                                            label: "نبذة",
                                            controller: controller.bioCont,
                                            validator: (val) => val!.isEmpty ? "هذا الحقل مطلوب" : null,
                                          ),
                                          PatientTextField(
                                            label: "عدد المناوبات",
                                            hint: controller.shiftsCountCont.text,
                                            controller: controller.shiftsCountCont,
                                            validator: (val) => val!.isEmpty ? "هذا الحقل مطلوب" : null,
                                            onChanged: (val) => controller.updateShiftsList(),
                                          ),
                                          Obx(() => ListView.builder(
                                            shrinkWrap: true,
                                            physics: NeverScrollableScrollPhysics(),
                                            itemCount: controller.shifts.length,
                                            itemBuilder: (context, index) {
                                              final shift = controller.shifts[index];
                                              return Padding(
                                                padding: EdgeInsets.symmetric(vertical: 1.vmin),
                                                child: Container(
                                                  padding: EdgeInsets.all(2.vmin),
                                                  decoration: BoxDecoration(
                                                    color: ConstColors.grey,
                                                    borderRadius: BorderRadius.circular(2.vmin),
                                                    border: Border.all(color: ConstColors.darkBlue),
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      MyDropdown(
                                                        validator: (val) {
                                                          if (val == null || val.isEmpty) {
                                                            return "هذا الحقل مطلوب !";}},
                                                        label: "اليوم",
                                                        list: controller.daysOfWeek
                                                            .map((e) => e['name'] as String)
                                                            .toList(),
                                                        onChanged: (val) {
                                                          final day = controller.daysOfWeek.firstWhere((e) => e['name'] == val);
                                                          shift.dayId = day['id'] as int;
                                                        },
                                                     ),
                                                      PatientTextField(
                                                        label: "من",
                                                        controller: TextEditingController(text: shift.from ?? ''),
                                                        onChanged: (val) => shift.from = val,
                                                        validator: (val) => val!.isEmpty ? "هذا الحقل مطلوب" : null,
                                                      ),
                                                      PatientTextField(
                                                        label: "إلى",
                                                        controller: TextEditingController(text: shift.to ?? ''),
                                                        onChanged: (val) => shift.to = val,
                                                        validator: (val) => val!.isEmpty ? "هذا الحقل مطلوب" : null,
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
                              SizedBox(height: 3.vmin),
                              controller.isLoadingDoctor2
                                  ? const CircularProgressIndicator(color: ConstColors.darkBlue)
                                  : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AppButton(
                                    text: "حفظ",
                                    onTap: () {
                                      if (formKey.currentState!.validate()) {
                                        controller.doctorUpdate(controller.doctor!.id);
                                      }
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
          ),
        ],
      ),
    );
  }
}
