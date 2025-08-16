import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/const/colors.dart';
import 'package:web_project/core/core_component/app_button.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/core/core_component/my_drawer.dart';
import 'package:web_project/core/core_component/my_dropdown.dart';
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
    final formKey = GlobalKey<FormState>();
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
                          controller.clearAllFields();
                          await controller.patients();
                      },
                      icon: Icon(Icons.arrow_forward, size: 5.vmin, color: Colors.white),
                    ),
                  ),
                  Form(
                    key: formKey,
                    child: Expanded(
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
                                          PatientTextField(
                                              label: "الاسم الأول",
                                              controller: controller.firstNameCont,
                                              validator: (value) {
                                                if(value!.isEmpty)
                                               return "هذا الحقل مطلوب !" ;
                                              },
                                          ),
                                          PatientTextField(
                                              label: "اسم الأب",
                                              controller: controller.fatherNameCont,
                                              validator: (value) {
                                              if(value!.isEmpty)
                                                return "هذا الحقل مطلوب !" ;
                                            },),
                                          PatientTextField(
                                              label: "الكنية",
                                              controller: controller.lastNameCont,
                                              validator: (value) {
                                              if(value!.isEmpty)
                                                return "هذا الحقل مطلوب !" ;
                                            },),
                                        MyDropdown(
                                            list: ["ذكر", "أنثى"],
                                            label: "الجنس",
                                            onChanged: (val) {
                                              controller.genderCont.text = val;
                                              controller.update();
                                            } ,
                                          ),
                                          PatientTextField(
                                              label: "تاريخ الميلاد",
                                              controller: controller.birthDateCont,
                                              validator: (value) {
                                              if(value!.isEmpty)
                                                return "هذا الحقل مطلوب !" ;
                                            },),
                                          PatientTextField(
                                              label: "الرقم الوطني",
                                              controller: controller.nationalNumberCont,
                                              validator: (value) {
                                              if(value!.isEmpty)
                                              return "هذا الحقل مطلوب !" ;
                                            },),
                                          PatientTextField(
                                              label: "العنوان",
                                              controller: controller.addressCont,
                                              validator: (value) {
                                              if(value!.isEmpty)
                                                return "هذا الحقل مطلوب !" ;
                                            },),
                                          PatientTextField(
                                              label: "رقم الموبايل",
                                              controller: controller.phoneCont,
                                              validator: (value) {
                                              if(value!.isEmpty)
                                                return "هذا الحقل مطلوب !" ;
                                            },),
                                          PatientTextField(
                                              label: "البريد الإلكتروني",
                                              controller: controller.emailCont,
                                              validator: (value) {
                                              if(value!.isEmpty)
                                                return "هذا الحقل مطلوب !" ;
                                              if(! value.isEmail)
                                                return "النص غير صالح !";
                                            },),
                                          PatientTextField(
                                              label: "كلمة المرور",
                                              controller: controller.passwordCont,
                                              validator: (value) {
                                              if(value!.isEmpty)
                                                return "هذا الحقل مطلوب !" ;
                                              if(value.length < 8)
                                                return "كلمة المرور يجب أن تكون على الأقل ٨ محارف !";
                                            },
                                              ),
                                          PatientTextField(
                                          label: "تأكيد كلمة المرور",
                                          controller: controller.confirmPasswordCont,
                                            validator: (value) {
                                              if(value!.isEmpty)
                                                return "هذا الحقل مطلوب !" ;
                                              if(value != controller.passwordCont.text)
                                                return "كلمة المرور غير متطابقة !";
                                            },
                                              ),
                                          MyDropdown(
                                            list: ["أعزب", "متزوج"],
                                            label: "الحالة الاجتماعية",
                                      onChanged: (val) => controller.socialStatusCont.text = val,
                                    )])),
                                    SizedBox(
                                      width: 5.vmin,
                                      height: 200.vmin,
                                      child: VerticalDivider(width: 2.vmin, color: Colors.black),
                                    ),
                                    Expanded(
                                      child: Column(
                                        children: [
                                          PatientTextField(
                                              label: "رقم للطوارئ",
                                              controller: controller.emergencyNumberCont,
                                              validator: (value) {
                                              if(value!.isEmpty)
                                                return "هذا الحقل مطلوب !" ;
                                            },),
                                          PatientTextField(
                                              label: "شركة التأمين",
                                              controller: controller.insuranceCompanyCont,
                                            validator: (value) {
                                              if(value!.isEmpty)
                                                return "هذا الحقل مطلوب !" ;
                                            },),
                                          PatientTextField(
                                              label: "رقم التأمين",
                                              controller: controller.insuranceNumberCont,
                                            validator: (value) {
                                              if(value!.isEmpty)
                                                return "هذا الحقل مطلوب !" ;
                                            },),
                                          MyDropdown(
                                            list: ["نعم", "لا"],
                                            label: "مدخن",
                                            onChanged: (val) => controller.smokerCont.text = val,
                                          ),
                                          MyDropdown(
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";}},
                                            list: ["+A", "-A", "+O", "-O", "+B", "-B", "+AB", "-AB"],
                                            label: "زمرة الدم",
                                            onChanged: (val) => controller.bloodTypeCont.text = val,
                                          ),
                                        controller.genderCont.text.isNotEmpty? controller.genderCont.text=="ذكر"?
                                        SizedBox():
                                        MyDropdown(
                                      validator: (val) {
                                            if (val == null || val.isEmpty) {
                                              return "هذا الحقل مطلوب !";}},
                                      list: ["نعم", "لا"],
                                      label: "حامل",
                                      onChanged: (val) => controller.pregnantCont.text = val,
                                    ) :SizedBox(),
                                         PatientTextField(
                                             label: "الأمراض الوراثية",
                                              hint: "متلازمة داون , فقر الدم الأنيميا",
                                              controller: controller.geneticDiseaseCont,
                                           validator: (value) {
                                             if(value!.isEmpty)
                                               return "هذا الحقل مطلوب !" ;
                                           },),
                                          PatientTextField(
                                             label: "الأمراض المزمنة",
                                              hint: "ضغط , سكري",
                                              controller: controller.chronicDiseaseCont,
                                            validator: (value) {
                                              if(value!.isEmpty)
                                                return "هذا الحقل مطلوب !" ;
                                            },),
                                          PatientTextField(
                                             label: "مواد تحسسية",
                                              hint: "بنسلين , مواد التخدير ",
                                              controller: controller.drugAllergyCont,
                                            validator: (value) {
                                              if(value!.isEmpty)
                                                return "هذا الحقل مطلوب !" ;
                                            },),
                                          PatientTextField(
                                              label: "عمليات سابقة",
                                              hint: "استئصال الزائدة الدودية , اسنئصال المرارة",
                                              controller: controller.lastOperationsCont,
                                            validator: (value) {
                                            if(value!.isEmpty)
                                              return "هذا الحقل مطلوب !" ;
                                          },),
                                          PatientTextField(
                                             label: "الأدوية الحالية",
                                              hint: "أوغمنتين , أسبيرين",
                                              controller: controller.presentMedicinesCont,
                                            validator: (value) {
                                              if(value!.isEmpty)
                                                return "هذا الحقل مطلوب !" ;
                                            },),
                                          MyDropdown(
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";}},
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
                              height: 5.vmin,
                              width: 5.vmin,
                              child: CircularProgressIndicator(color: ConstColors.darkBlue)): AppButton(
                                text: "حفظ",
                                onTap: () async {
                                  if(formKey.currentState!.validate())
                                  { await controller.storePatient();}
                                },
                                width: 20.vmin,
                              ),
                            ],
                          ),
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
