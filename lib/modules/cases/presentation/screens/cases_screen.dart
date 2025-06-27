import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/const/colors.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/core/core_component/my_drawer.dart';
import '../components/case_container.dart';

class CaseScreen extends StatelessWidget {
  const CaseScreen({super.key});

  static const name = "/Case";
  static final page = GetPage(
    name: name,
    page: ()=> CaseScreen(),
    // middlewares: ,
    // binding:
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
              MyAppbar(text: "حالات مرضية"),
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 0.11.vmin
                  ),
                  itemCount: 10,
                  itemBuilder: (context, i) => CaseContainer()),
              ),
            ],
          ),
        ),
   ])
    );
  }
}
//TODO :: responsive , appbar pages ,