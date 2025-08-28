import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/core/core_component/my_my_appbar.dart';
import 'package:web_project/modules/donors_cases/presentation/controllers/donor_cases_binding.dart';
import 'package:web_project/modules/donors_cases/presentation/controllers/donor_cases_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../components/donor_case_container.dart';

class DonorsCasesScreen extends GetView<DonorCasesController>{
  const  DonorsCasesScreen({super.key});

  static const name="/donors_cases";
  static final page = GetPage(
    name: name,
    page: () => const DonorsCasesScreen(),
    binding: DonorCasesBinding(),
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Row(
            children: [
              MyDrawer(),
              Expanded(
                flex: 4,
                child: GetBuilder<DonorCasesController>(
                    initState: (state) {
                      WidgetsBinding.instance.addPostFrameCallback(
                              (_) {
                                controller.donations();
                                controller.fetchExtraMoney();
                                });},
                    builder: (controller) {
                    return Column(
                      children: [
                        MyAppbarWithExtra(),
                        Expanded(
                        child:
                            controller.isLoadingDonation ?
                            const Center(child: CircularProgressIndicator(
                            color: ConstColors.darkBlue)) :
                        GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 0.75),
                        itemCount: controller.data!.length,
                        itemBuilder: (context, i) => DonorCaseContainer(donation : controller.data![i])),
                        )
                     ]);
                  }
                )
               )])
               );
  }
}
