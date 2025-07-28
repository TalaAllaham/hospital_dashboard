import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/modules/donors_cases/presentation/controllers/donor_cases_binding.dart';
import 'package:web_project/modules/donors_cases/presentation/controllers/donor_cases_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../../../patients/presentation/components/patient_list_tile.dart';

class DonorCasesInfoScreen extends GetView<DonorCasesController> {
  const DonorCasesInfoScreen({super.key});

  static const name = "/donorinfo";
  static final page = GetPage(
    name: name,
    binding: DonorCasesBinding(),
    page: () => const DonorCasesInfoScreen(),
  );


  @override
  Widget build(BuildContext context) {
    final model = controller.donation;

    return Scaffold(
      body: Row(
        children: [
          MyDrawer(),
          Expanded(
            flex: 4,
            child: GetBuilder<DonorCasesController>(
              initState: (state) {
                if (model != null) {
                  controller.donationInfo(model.id!);
                }
              },
              builder: (controller) {
                if (model == null) {
                  return const Center(child: Text("لا توجد بيانات حالياً"));
                }

                return Column(
                  children: [
                    MyAppbar(
                      text:
                      "${model.donor?.firstName ?? ''} ${model.donor
                          ?.fatherName ?? ''} ${model.donor?.lastName ?? ''}",
                      backButton: IconButton(
                        onPressed: () => Get.back(),
                        icon: Icon(Icons.arrow_forward,
                            size: 5.vmin, color: Colors.white),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 100.vmin,
                        margin: EdgeInsets.all(2.vmin),
                        padding: EdgeInsets.all(2.vmin),
                        decoration: BoxDecoration(
                          color: ConstColors.grey,
                          borderRadius:
                          BorderRadius.all(Radius.circular(3.vmin)),
                          border: Border.all(
                              width: .2.vmin, color: ConstColors.darkBlue),
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              ListTile(
                                title: Text(
                                  "${model.donor?.firstName ?? ''} ${model.donor
                                      ?.fatherName ?? ''} ${model.donor
                                      ?.lastName ?? ''}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 6.5.spa,
                                  ),
                                ),
                                leading: CircleAvatar(
                                  radius: 5.vmin,
                                  backgroundColor: ConstColors.darkBlue,
                                  child: Icon(Icons.person,
                                      color: Colors.white, size: 5.5.vmin),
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
                                          title: "حالة المرضية",
                                          trailing:
                                          model.disease?.patientStatus ?? '',
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 2.vmin,
                                    height: 80.vmin,
                                    child: VerticalDivider(
                                      width: 2.vmin,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Expanded(child: Column(children: [])),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}