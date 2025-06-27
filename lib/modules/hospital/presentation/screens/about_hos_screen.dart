import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/modules/hospital/presentation/controllers/about_binding.dart';
import 'package:web_project/modules/hospital/presentation/controllers/about_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_appbar.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../../../patients/presentation/components/patient_text_field.dart';
import '../../../specialties/presentation/components/speciality_popup.dart';

class AboutHosScreen extends GetView<AboutController> {
  const AboutHosScreen({super.key});

  static const name = "/abouthos";
  static final page = GetPage(
    name: name,
    page: () => AboutHosScreen(),
    binding: AboutBinding(),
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
                MyAppbar(text: "حول المشفى"),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(2.vmin),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            SizedBox(width: 10.vmin),
                            CircleAvatar(
                              radius: 13.vmin,
                              foregroundImage: ExactAssetImage("logo.png"),
                              backgroundColor: Colors.transparent,
                            ),
                            SizedBox(width: 4.vmin),
                            GetBuilder<AboutController>(
                              builder: (controller) => Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    controller.nameArController.text,
                                    style: TextStyle(
                                      fontSize: 10.spa,
                                      fontWeight: FontWeight.bold,
                                      color: ConstColors.darkBlue,
                                    ),
                                  ),
                                  Text(
                                    controller.nameEnController.text,
                                    style: TextStyle(
                                      fontSize: 10.spa,
                                      fontWeight: FontWeight.bold,
                                      color: ConstColors.darkBlue,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 10.vmin
                            ),
                            CircleAvatar(
                              radius: 4.5.vmin,
                              backgroundColor: ConstColors.darkBlue,
                              child: IconButton(
                                onPressed: () => SpecialtyPopup.specialityDialog(
                                  message: "أدخل اسم المشفى:",
                                  nextField: true,
                                  context: context,
                                  error: "الرجاء إدخال اسم المشفى",
                                  height: 45.vmin,
                                  width: 50.vmin,
                                  onAdd: (String name1, String name2) {
                                    controller.addHospitalName(name1, name2);
                                  },
                                ),
                                icon: Icon(Icons.edit,
                                    size: 5.vmin, color: ConstColors.white),
                              ),
                            ),
                            SizedBox(width: 10.vmin),
                          ],
                        ),
                      ],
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
