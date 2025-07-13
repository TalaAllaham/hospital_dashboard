import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../components/consultation_container.dart';
import '../controllers/consultations_binding.dart';
import '../controllers/consultations_controller.dart';

class ConsultationsScreen extends GetView<ConsultationsController> {
  const ConsultationsScreen({super.key});

  static const name="/consultation";
  static final page = GetPage(
    name: name,
    page: () => const ConsultationsScreen(),
    binding: ConsultationsBinding(),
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
                      child: GetBuilder<ConsultationsController>(
                      initState: (state) {
                        WidgetsBinding.instance.addPostFrameCallback(
                         (_) => controller.consultations());},
                      builder: (controller) => controller.isLoadingConsultation ?
                       const Center(child: CircularProgressIndicator( color:ConstColors.darkBlue)) :
                        GridView.builder(
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                childAspectRatio: 0.125.vmin
                            ),
                            itemCount: controller.data!.length,
                            itemBuilder: (context, i) => ConsultationContainer(consultation: controller.data![i]))
                    ),
                    )],
              ),
            )]
                )
    );
  }
}
