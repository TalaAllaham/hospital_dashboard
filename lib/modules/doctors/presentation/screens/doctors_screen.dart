import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_project/core/core_component/my_drawer.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/core/core_component/my_floating_button.dart';
import 'package:web_project/modules/doctors/presentation/controllers/doctors_controller.dart';
import 'package:web_project/modules/doctors/presentation/screens/add_doctor_screen.dart';
import '../../../../core/core_component/state_component.dart';
import '../component/doctor_container.dart';
import '../controllers/doctors_binding.dart';

class DoctorsScreen extends GetView<DoctorsController> {
  const DoctorsScreen({super.key});

  static const name = "/doctor";
  static final page = GetPage(
    name: name,
    page: () => const DoctorsScreen(),
    binding: DoctorsBinding(),
    //middlewares: [
    //   LoginMiddleware(),
    // ]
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
                MyAppbar(text: "الأطباء"),
                Expanded(
                  child: Stack(
                   children: [
                  GetBuilder<DoctorsController>(
                  builder: (_) => StateComponent(
                  state: controller.state,
                  onSuccess: (_,data) => RefreshIndicator(
                      onRefresh: () async => controller.loadData(),
                      child:
                      GridView.builder(
                        itemCount: controller.data.length,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 1.5
                        ),
                        itemBuilder: (context, i) => DoctorContainer(doctor: controller.data[i]))))),
                    MyFloatingButton(function: () => Get.toNamed(AddDoctorScreen.name))
                  ]),
                ),
              ],
            ),
          ),
        ]));
  }
}
