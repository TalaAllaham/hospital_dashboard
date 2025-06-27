import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/app_button.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/core/core_component/my_dropdown.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../components/patient_text_field.dart';
import '../controllers/patients/patients_controller.dart';

class EditPatientScreen extends StatelessWidget {
  const EditPatientScreen({super.key});

  static const name = "/editpatient";
  static final page = GetPage(
    name: name,
    page: () => const EditPatientScreen(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          MyDrawer(),
          GetBuilder<PatientsController>(
         builder:(controller)=> Expanded(
              flex: 4,
              child: Column(
                children: [
                  MyAppbar(text: "تعديل معلومات المريض",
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
                        border: Border.all(
                            width: .2.vmin, color: ConstColors.darkBlue),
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
                                        PatientTextField(
                                          label: "الاسم الاول",
                                          controller:controller.firstNameCont ,
                                        ),
                                        PatientTextField(
                                          label: "الاسم الاب",
                                          controller: controller.fatherNameCont,
                                        ),
                                        PatientTextField(
                                          label: "الاسم الكنية",
                                          controller: TextEditingController(
                                              text: "محمد مهند الرفاعي"),
                                        ),
                                        SizedBox(height: .5.vmin),
                                        PatientTextField(
                                          label: "تاريخ الميلاد",
                                          controller: TextEditingController(
                                              text: "30/6/2004"),
                                        ),
                                        SizedBox(height: .5.vmin),
                                        PatientTextField(
                                          label: "العنوان",
                                          controller: TextEditingController(
                                              text: "ركن الدين"),
                                        ),
                                        SizedBox(height: .5.vmin),
                                        PatientTextField(
                                          label: "الرقم الوطني",
                                          keyboardType: TextInputType.number,
                                          controller: TextEditingController(
                                              text: "100200587"),
                                        ),
                                       MyDropdown(
                                         hint: "غير موثوق به",
                                           list: [
                                         "غير موثوق به",
                                         "موثوق به"
                                       ],
                                           label: "الحالة", onChanged: null,),
                                        SizedBox(height: .5.vmin),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 5.vmin,
                                    height: 100.vmin,
                                    child: VerticalDivider(
                                      width: 2.vmin,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        PatientTextField(
                                          label: "رقم الهاتف",
                                          hint: "أدخل رقم الهاتف",
                                          keyboardType: TextInputType.phone,
                                          controller: TextEditingController(
                                              text: "09825465"),
                                        ),
                                        SizedBox(height: .5.vmin),
                                        PatientTextField(
                                          label: "البريد الإلكتروني",
                                          keyboardType:
                                              TextInputType.emailAddress,
                                          controller: TextEditingController(
                                              text: "sdldfp@gmail.com"),
                                        ),
                                        SizedBox(height: .5.vmin),
                                        MyDropdown(list: [
                                          "A+",
                                          "A-",
                                          "O+",
                                          "O-",
                                          "B+",
                                          "B-",
                                          "AB+",
                                          "AB-",
                                        ], label: "زمرة الدم", hint: "A+", onChanged: null,),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 3.vmin),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                GetBuilder<PatientsController>(
                                  builder:(_)=>  AppButton(
                                    text: "حفظ",
                                    onTap: () {
                                    },
                                    width: 18.vmin,
                                  ),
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
