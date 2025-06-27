import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/modules/appointments/presentation/screens/add_appointment_screen.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../../../../core/core_component/my_appbar.dart';
import '../../../../core/core_component/my_floating_button.dart';
import '../../components/appointment_container.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});

  static const name = "/appointments";
  static final page = GetPage(
    name: name,
    page: () => const AppointmentsScreen(),
  );

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {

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
                    MyAppbar(text: "المواعيد"),
                    Expanded(
                      child: Stack(
                        children: [
                          GridView.builder(
                            itemCount: 20,
                            gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              childAspectRatio: 0.13.vmin,
                            ),
                            padding: EdgeInsets.all(2.vmin),
                            itemBuilder: (context, i) => AppointmentContainer(),
                          ),
                          MyFloatingButton(function: () {
                            Get.toNamed(AddAppointmentScreen.name);
                          })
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
