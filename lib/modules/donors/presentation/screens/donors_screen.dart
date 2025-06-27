import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../components/donor_container.dart';

class DonorsScreen extends StatelessWidget {
  const  DonorsScreen({super.key});

  static const name="/donors";
  static final page = GetPage(
    name: name,
    page: () => const DonorsScreen(),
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
                flex: 4,
                child: Column(
                  children: [
                    MyAppbar(text: "المتبرعين"),
                    Expanded(
                      child: GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              childAspectRatio: 0.1.vmin),
                          itemCount: 10,
                          itemBuilder: (context, i) => DonorContainer()),
                    ),
                  ],
                ),
              ),
            ])
    );
  }
}
