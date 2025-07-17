import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/core/core_component/my_drawer.dart';
import 'package:web_project/core/core_component/my_floating_button.dart';
import 'package:web_project/modules/patients/presentation/controllers/patients/patients_controller.dart';
import 'package:web_project/modules/patients/presentation/screens/add_patient_screen.dart';
import '../../../../core/const/colors.dart';
import '../components/patient_container.dart';
import '../controllers/patients/patients_binding.dart';

class PatientsScreen extends GetView<PatientsController> {
  const PatientsScreen({super.key});

  static const name = "/patient";
  static final page = GetPage(
    name: name,
    page: () => const PatientsScreen(),
    binding: PatientsBinding(),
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
                MyAppbar(text: "المرضى"),
                Expanded(
                  child: Stack(
                    children: [
                      GetBuilder<PatientsController>(
                          initState: (state) {
                             WidgetsBinding.instance.addPostFrameCallback(
                             (_) => controller.patients());},
                          builder: (controller) => controller.isLoadingPatient?
                             const Center(child: CircularProgressIndicator(
                               color: ConstColors.darkBlue,
                             )): GridView.builder(
                               itemCount: controller.data!.length,
                               gridDelegate:
                               SliverGridDelegateWithFixedCrossAxisCount(
                                 crossAxisCount: 3,
                                 childAspectRatio: 0.119.vmin,
                               ),
                               padding: EdgeInsets.all(.5.vmin),
                               itemBuilder: (context, i) => PatientContainer(patient: controller.data![i]),
                             )),
                      Positioned(
                          right: 5.vmin,
                          bottom: 5.vmin,
                          child: MyFloatingButton(function: () {
                            controller.clearAllFields();
                            Get.toNamed(AddPatientScreen.name);
                          }))
                    ]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
  }
}
