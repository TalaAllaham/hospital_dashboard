import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/core/core_component/my_drawer.dart';
import 'package:web_project/modules/appointments%20requests/controllers/app_request_binding.dart';
import 'package:web_project/modules/appointments%20requests/controllers/app_request_controller.dart';
import '../components/app_request_container.dart';

class AppointmentsRequestsScreen extends GetView<AppRequestController> {
   const AppointmentsRequestsScreen({super.key});

  static const name = "/AppointmentRequests";
  static final page = GetPage(
      name: name,
      page: () => AppointmentsRequestsScreen(),
      binding: AppRequestBinding()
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
                MyAppbar(text: "طلبات المواعيد"),
                Expanded(
                  child: GridView.builder(
                    padding: EdgeInsets.all(2.h),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 0.13.vmin,
                    ),
                  itemCount: controller.requests.length,
                  itemBuilder: (context, index) {
                    final request = controller.requests[index];
                    return AppRequestContainer(index: index, request: request);   // );
                    },
                  )),
              ],
            ),
          )
        ],
      ),
    );
  }
}
