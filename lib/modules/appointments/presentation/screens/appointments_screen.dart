import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/modules/appointments%20requests/presentation/screens/appointments_requests_screen.dart';
import 'package:web_project/modules/appointments/presentation/controllers/appointment_binding.dart';
import 'package:web_project/modules/appointments/presentation/controllers/appointment_controller.dart';
import 'package:web_project/modules/appointments/presentation/screens/add_appointment_screen.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../../../../core/core_component/my_appbar.dart';
import '../../../../core/core_component/my_floating_button.dart';
import '../components/appointment_container.dart';

class AppointmentsScreen extends GetView<AppointmentController> {
  const AppointmentsScreen({super.key});

  static const name = "/appointments";
  static final page = GetPage(
    name: name,
    page: () => const AppointmentsScreen(),
    binding: AppointmentBinding()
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
                    MyAppbar(
                      action: true,
                      text: "المواعيد",
                      txt: "طلبات المواعيد",
                      onTap: () => Get.toNamed(AppointmentsRequestsScreen.name)),
                    Expanded(
                      child: Stack(
                        children: [
                          GetBuilder<AppointmentController>(
                            initState: (state) {
                            WidgetsBinding.instance.addPostFrameCallback(
                            (_) => controller.appointments());},
                            builder: (controller) => controller.isLoading ?
                              const Center(child: CircularProgressIndicator( color:ConstColors.darkBlue)) :
                              GridView.builder(
                              itemCount: controller.data!.length,
                                gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  childAspectRatio: 1.1,
                                ),
                                padding: EdgeInsets.all(2.vmin),
                                itemBuilder: (context, i) => AppointmentContainer(controller.data![i]),
                              )
                          ),
                          Positioned(
                              right: 5.vmin,
                              bottom: 5.vmin,
                              child: MyFloatingButton(function: ()=> Get.toNamed(AddAppointmentScreen.name)))
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ])
    );
  }
}
