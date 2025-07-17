import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/modules/donors/presentation/controllers/donors_binding.dart';
import 'package:web_project/modules/donors/presentation/controllers/donors_controllers.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../components/donor_container.dart';

class DonorsScreen extends GetView<DonorsController> {
  const  DonorsScreen({super.key});

  static const name="/donors";
  static final page = GetPage(
    name: name,
    page: () => const DonorsScreen(),
    binding: DonorsBinding(),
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
                    GetBuilder<DonorsController>(
                      initState: (state) {
                        WidgetsBinding.instance.addPostFrameCallback(
                            (_) => controller.donors());},
                      builder: (controller) => controller.isLoadingDonor ?
                      Expanded(
                        child: const Center(child: CircularProgressIndicator(
                          color: ConstColors.darkBlue,
                        )),
                      ): Expanded(
                          child: GridView.builder(
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  childAspectRatio: 0.113.vmin),
                              itemCount: controller.data!.length,
                              itemBuilder: (context, i) => DonorContainer(donor: controller.data![i])),
                        )
                    ),
                  ],
                ),
              ),
            ])
    );
  }
}
