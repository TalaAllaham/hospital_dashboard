import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/app_button.dart';
import 'package:web_project/modules/patients/presentation/components/patient_text_field.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_drawer.dart';
import 'package:web_project/core/core_component/my_appbar.dart';

class EditDoctorScreen extends StatelessWidget {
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
                                      onPressed: () {},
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
                                      PatientTextField(
                                        label: "الاسم الكامل",
                                        controller: TextEditingController(
                                            text: "محمد مهند الرفاعي"),
                                      ),
                                      SizedBox(height: .5.vmin),
                                      PatientTextField(
                                        label: "تاريخ الميلاد",
                                        controller:
                                            TextEditingController(text: "30/6/2004"),
                                      ),
                                      SizedBox(height: .5.vmin),
                                      PatientTextField(
                                        label: "العنوان",
                                        controller:
                                            TextEditingController(text: "ركن الدين"),
                                      ),
                                      SizedBox(height: .5.vmin),
                                      PatientTextField(
                                        label: "الرقم الوطني",
                                        keyboardType: TextInputType.number,
                                        controller:
                                            TextEditingController(text: "100200587"),
                                      ),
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
                                  child: Column(children: [
                                    PatientTextField(
                                      label: "رقم الهاتف",
                                      hint: "أدخل رقم الهاتف",
                                      keyboardType: TextInputType.phone,
                                      controller:
                                          TextEditingController(text: "09825465"),
                                    ),
                                    SizedBox(height: .5.vmin),
                                    PatientTextField(
                                      label: "البريد الإلكتروني",
                                      keyboardType: TextInputType.emailAddress,
                                      controller: TextEditingController(
                                          text: "sdldfp@gmail.com"),
                                    ),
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
                                onTap: () {},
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
        ],
      ),
    );
  }
}
