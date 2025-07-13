import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/core/core_component/my_drawer.dart';
import '../../../../core/const/colors.dart';
import '../components/app_request_container.dart';
import '../controllers/app_request_binding.dart';
import '../controllers/app_request_controller.dart';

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
                       child: GetBuilder<AppRequestController>(
                       initState: (state) {
                       WidgetsBinding.instance.addPostFrameCallback(
                        (_) => controller.appointments());},
                       builder: (controller) =>
                       controller.isLoadingApp ?
                       const Center(child: CircularProgressIndicator( color:ConstColors.darkBlue)) :
                       GridView.builder(
                            padding: EdgeInsets.all(2.h),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              childAspectRatio: 0.13.vmin,
                            ),
                          itemCount: controller.data!.length ,
                          itemBuilder: (context, i) {
                            return AppRequestContainer(controller.data![i]);   // );
                            },
                          )
                      )),
                  ],
                ),
          )
        ],
      ),
    );
  }
}
