import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/const/colors.dart';
import 'package:web_project/core/core_component/app_button.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/core/core_component/my_drawer.dart';
import 'package:web_project/core/core_component/my_dropdown.dart';
import 'package:web_project/core/core_component/my_snackbar.dart';
import 'package:web_project/modules/patients/presentation/components/patient_text_field.dart';
import 'package:web_project/modules/patients/presentation/controllers/patients/patients_binding.dart';
import 'package:web_project/modules/patients/presentation/controllers/patients/patients_controller.dart';

class AddPatientScreen extends GetView<PatientsController> {
  const AddPatientScreen({super.key});

  static const name = "/addpatient";
  static final page = GetPage(
    name: name,
    page: () => const AddPatientScreen(),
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
                    text: "إضافة مريض جديد",
                    backButton: IconButton(
                      onPressed: () async{
                        Get.back();
                        await controller.patients();},
                      icon: Icon(Icons.arrow_forward, size: 5.vmin, color: Colors.white),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.all(1.vmin),
                      padding: EdgeInsets.all(1.5.vmin),
                      decoration: BoxDecoration(
                        color: ConstColors.grey,
                        borderRadius: BorderRadius.circular(3.vmin),
                        border: Border.all(width: .2.vmin, color: ConstColors.darkBlue),
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(1.5.vmin),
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
                                          onChanged: (val) {
                                            controller.genderCont.text = val;
                                            print("${controller.genderCont.text}");
                                            controller.update();

                                          } ,
                                        ),
                                        PatientTextField(label: "تاريخ الميلاد", controller: controller.birthDateCont),
                                        PatientTextField(label: "الرقم الوطني", controller: controller.nationalNumberCont),
                                        PatientTextField(label: "العنوان", controller: controller.addressCont),
                                        PatientTextField(label: "رقم الموبايل", controller: controller.phoneCont),
                                        PatientTextField(label: "البريد الإلكتروني", controller: controller.emailCont),
                                        PatientTextField(label: "كلمة المرور", controller: controller.passwordCont),
                                        PatientTextField(label: "تأكيد كلمة المرور", controller: controller.confirmPasswordCont),
                                        MyDropdown(
                                          list: ["أعزب", "متزوج"],
                                          label: "الحالة الاجتماعية",
                                    onChanged: (val) => controller.socialStatusCont.text = val,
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
                                        PatientTextField(label: "رقم للطوارئ", controller: controller.emergencyNumberCont),
                                        PatientTextField(label: "شركة التأمين", controller: controller.insuranceCompanyCont),
                                        PatientTextField(label: "رقم التأمين", controller: controller.insuranceNumberCont),
                                        MyDropdown(
                                          list: ["نعم", "لا"],
                                          label: "مدخن",
                                          onChanged: (val) => controller.smokerCont.text = val,
                                        ),
                                        MyDropdown(
                                          list: ["A+", "A-", "O+", "O-", "B+", "B-", "AB+", "AB-"],
                                          label: "زمرة الدم",
                                          onChanged: (val) => controller.bloodTypeCont.text = val,
                                        ),
                                      controller.genderCont.text.isNotEmpty?   controller.genderCont.text=="ذكر"? SizedBox():   MyDropdown(
                                    list: ["نعم", "لا"],
                                    label: "حامل",
                                    onChanged: (val) => controller.pregnantCont.text = val,
                                  ) :SizedBox(),
                                        MyDropdown(
                                          list: ["فقر الدم المنجلي", "متلازمة داون", "لا يوجد"],
                                          label: "أمراض وراثية",
                                          onChanged: (val) => controller.geneticDiseaseCont.text = val,
                                        ),
                                        MyDropdown(
                                          list: ["ضغط", "سكري", "لا يوجد"],
                                          label: "أمراض مزمنة",
                                          onChanged: (val) => controller.chronicDiseaseCont.text = val,
                                        ),
                                        MyDropdown(
                                          list: ["بنسيلين", "لا يوجد"],
                                          label: "مادة تحسسية",
                                          onChanged: (val) => controller.drugAllergyCont.text = val,
                                        ),
                                        MyDropdown(
                                          list: [ "لا يوجد"],
                                          label: "عمليات سابقة",
                                          onChanged: (val) => controller.lastOperationsCont.text = val,
                                        ),
                                        MyDropdown(
                                          list: [ "لا يوجد"],
                                          label: "أدوية حالية",
                                          onChanged: (val) => controller.presentMedicinesCont.text = val,
                                        ),
                                        MyDropdown(
                                          list: ["موثوق", "غير موثوق"],
                                          label: "الحالة",
                                          onChanged: (val) => controller.statueCont.text = val,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 3.vmin),
                           controller.isLoading ?
                          SizedBox(
                            height: 8.vmin,
                            width: 8.vmin,
                            child: CircularProgressIndicator(color: ConstColors.darkBlue)): AppButton(
                              text: "حفظ",
                              onTap: () async {
                                controller.isLoading = true;
                                controller.update();
                                controller.check()?await controller.storePatient():MySnackBar.show(message: "أدخل الحقول المطلوبة ");
                                controller.isLoading = false;
                                controller.update();
                              },
                              width: 20.vmin,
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
