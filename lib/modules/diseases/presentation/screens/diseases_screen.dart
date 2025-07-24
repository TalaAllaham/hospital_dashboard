import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/core/core_component/my_drawer.dart';
import 'package:web_project/modules/diseases/presentation/controllers/diseases_binding.dart';
import 'package:web_project/modules/diseases/presentation/controllers/diseases_controller.dart';
import '../../../../core/const/colors.dart';
import '../components/disease_container.dart';

class DiseasesScreen extends GetView<DiseasesController>{
  const DiseasesScreen({super.key});

  static const name = "/Diseases";
  static final page = GetPage(
    name: name,
    page: ()=> DiseasesScreen(),
    binding: DiseasesBinding()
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
              MyAppbar(text: "الحالات المرضية"),
              Expanded(
                child: GetBuilder<DiseasesController>(
                    initState: (state) {
                      WidgetsBinding.instance.addPostFrameCallback(
                              (_) => controller.diseases());},
                    builder: (controller) => controller.isLoadingDisease?
                    const Center(child: CircularProgressIndicator(
                      color: ConstColors.darkBlue,
                    )): GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 0.68
                      ),
                      itemCount: controller.data!.length,
                      itemBuilder: (context, i) => DiseaseContainer(disease: controller.data![i]))
                ),
              ),
            ],
          ),
        ),
   ])
    );
  }
}
