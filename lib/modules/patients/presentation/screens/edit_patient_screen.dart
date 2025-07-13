import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/app_button.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/core/core_component/my_dropdown.dart';
import 'package:web_project/modules/doctors/presentation/controllers/doctors_controller.dart';
import 'package:web_project/modules/patients/presentation/controllers/patients/patients_binding.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../components/patient_text_field.dart';
import '../controllers/patients/patients_controller.dart';

class EditPatientScreen extends GetView<PatientsController> {
  const EditPatientScreen({super.key});

  static const name = "/editpatient";
  static final page = GetPage(
    name: name,
    page: () => const EditPatientScreen(),
    binding: PatientsBinding()
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          MyDrawer(),
          GetBuilder<PatientsController>(
            builder: (controller) => Expanded(
              flex: 4,
              child: Column(
                children: [
                  MyAppbar(
                    text: "تعديل معلومات المريض",
                    backButton: IconButton(
                      onPressed: () => Get.back(),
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
                                          onChanged: (val) {
                                            controller.genderCont.text = val;
                                            print("${controller.genderCont.text}");
                                            controller.update();
                                          },
                                        ),
                                        PatientTextField(label: "تاريخ الميلاد", controller: controller.birthDateCont),
                                        PatientTextField(label: "الرقم الوطني", controller: controller.nationalNumberCont),
                                        PatientTextField(label: "العنوان", controller: controller.addressCont),
                                        PatientTextField(label: "رقم الموبايل", controller: controller.phoneCont),
                                        PatientTextField(label: "البريد الإلكتروني", controller: controller.emailCont),
                                        PatientTextField(label: "كلمة المرور", controller: controller.passwordCont),
                                        PatientTextField(label: "تأكيد كلمة المرور", controller: controller.confirmPasswordCont),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 5.vmin,
                                    height: 185.vmin,
                                    child: VerticalDivider(width: 2.vmin, color: Colors.black),
                                  ),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        MyDropdown(
                                          list: ["أعزب", "متزوج"],
                                          label: "الحالة الاجتماعية",
                                          hint: controller.socialStatusCont.text,
                                          onChanged: (val) => controller.socialStatusCont.text = val,
                                        ),
                                        PatientTextField(label: "رقم للطوارئ", controller: controller.emergencyNumberCont),
                                        PatientTextField(label: "شركة التأمين", controller: controller.insuranceCompanyCont),
                                        PatientTextField(label: "رقم التأمين", controller: controller.insuranceNumberCont),
                                        MyDropdown(
                                          list: ["نعم", "لا"],
                                          label: "مدخن",
                                          hint: controller.smokerCont.text,
                                          onChanged: (val) => controller.smokerCont.text = val,
                                        ),
                                        MyDropdown(
                                          list: ["A+", "A-", "O+", "O-", "B+", "B-", "AB+", "AB-"],
                                          label: "زمرة الدم",
                                          hint: controller.bloodTypeCont.text,
                                          onChanged: (val) => controller.bloodTypeCont.text = val,
                                        ),
                                        controller.genderCont.text.isNotEmpty
                                            ? controller.genderCont.text == "ذكر"
                                            ? SizedBox()
                                            : MyDropdown(
                                          list: ["نعم", "لا"],
                                          label: "حامل",
                                          hint: controller.pregnantCont.text,
                                          onChanged: (val) => controller.pregnantCont.text = val,
                                        )
                                            : SizedBox(),
                                        MyDropdown(
                                          list: ["فقر الدم المنجلي", "متلازمة داون", "لا يوجد"],
                                          label: "أمراض وراثية",
                                          hint: controller.geneticDiseaseCont.text,
                                          onChanged: (val) => controller.geneticDiseaseCont.text = val,
                                        ),
                                        MyDropdown(
                                          list: ["ضغط", "سكري", "لا يوجد"],
                                          label: "أمراض مزمنة",
                                          hint: controller.chronicDiseaseCont.text,
                                          onChanged: (val) => controller.chronicDiseaseCont.text = val,
                                        ),
                                        MyDropdown(
                                          list: ["بنسيلين", "لا يوجد"],
                                          label: "مادة تحسسية",
                                          hint: controller.drugAllergyCont.text,
                                          onChanged: (val) => controller.drugAllergyCont.text = val,
                                        ),
                                        MyDropdown(
                                          list: ["لا يوجد"],
                                          label: "عمليات سابقة",
                                          hint: controller.lastOperationsCont.text,
                                          onChanged: (val) => controller.lastOperationsCont.text = val,
                                        ),
                                        MyDropdown(
                                          list: ["لا يوجد"],
                                          label: "أدوية حالية",
                                          hint: controller.presentMedicinesCont.text,
                                          onChanged: (val) => controller.presentMedicinesCont.text = val,
                                        ),
                                        MyDropdown(
                                          list: ["موثوق", "غير موثوق"],
                                          label: "الحالة",
                                          hint: controller.statueCont.text,
                                          onChanged: (val) => controller.statueCont.text = val,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 1.vmin),
                            controller.isLoadingPatient2
                                ? CircularProgressIndicator(color: ConstColors.darkBlue)
                                : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppButton(
                                  text: "حفظ",
                                  onTap: ()  {
                                    controller.patientUpdate(controller.patient!.id);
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
