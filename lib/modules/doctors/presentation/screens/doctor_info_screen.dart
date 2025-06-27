import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../../../patients/presentation/components/patient_list_tile.dart';
import '../../../../core/core_component/my_appbar.dart';

class DoctorInfoScreen extends StatelessWidget {
  const DoctorInfoScreen({super.key});

  static const name = "/doctorinfo";
  static final page = GetPage(
    name: name,
    page: () => const DoctorInfoScreen(),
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
                  MyAppbar(text: " ",
                  backButton: IconButton(
                  onPressed: () => Get.back(),
                  icon: Icon(Icons.arrow_forward,size: 5.vmin,color: Colors.white,))
              ),
                  Expanded(
                    child: Container(
                      height: double.infinity,
                      margin: EdgeInsets.all(2.vmin),
                      padding: EdgeInsets.all(2.vmin),
                      decoration: BoxDecoration(
                        color: ConstColors.grey,
                        borderRadius: BorderRadius.all(Radius.circular(3.vmin)),
                        border:
                            Border.all(width: .2.vmin, color: ConstColors.darkBlue),
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            ListTile(
                              title: Text("محمد مهند الرفاعي",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 6.5.spa)),
                              leading: CircleAvatar(
                                backgroundColor: ConstColors.darkBlue,
                                child: Icon(Icons.person,
                                    color: Colors.white, size: 5.vmin),
                              ),
                            ),
                            Divider(
                              color: Colors.black,
                              indent: 2.vmin,
                              endIndent: 3.vmin,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "الرقم الوطني :",
                                          trailing: "100200587"),
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "الرقم الوطني :",
                                          trailing: "100200587"),
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "الرقم الوطني :",
                                          trailing: "100200587"),
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "الرقم الوطني :",
                                          trailing: "100200587"),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: 2.vmin,
                                  height: 100.vmin,
                                  child: VerticalDivider(
                                    width: 2.vmin,
                                    color: Colors.black,
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    children: [
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "تاريخ الميلاد :",
                                          trailing: "30/6/2004"),
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "العنوان :",
                                          trailing: "ركن الدين"),
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "الرقم الوطني :",
                                          trailing: "100200587"),
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "تاريخ الميلاد :",
                                          trailing: "30/6/2004"),
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "العنوان :",
                                          trailing: "ركن الدين"),
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "الرقم الوطني :",
                                          trailing: "100200587"),
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "تاريخ الميلاد :",
                                          trailing: "30/6/2004"),
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "العنوان :",
                                          trailing: "ركن الدين"),
                                      PatientListTile(
                                          size: 6.5.spa,
                                          title: "الرقم الوطني :",
                                          trailing: "100200587"),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              )),
        ],
      ),
    );
  }
}
