import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../components/consultation_container.dart';

class ConsultationsScreen extends StatelessWidget {
  const ConsultationsScreen({super.key});

  static const name="/consultation";
  static final page = GetPage(
    name: name,
    page: () => const ConsultationsScreen(),
    //binding: LoginBinding(),
    // middlewares: [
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
              child: Column(
                  children: [
                    MyAppbar(text: "الاستشارات"),
                    Expanded(
                      child: GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              childAspectRatio: 0.125.vmin
                          ),
                          itemCount: 10,
                          itemBuilder: (context, i) => ConsultationContainer()),
                    ),
                  ],
              ),
            )]
                )
    );
  }
}
