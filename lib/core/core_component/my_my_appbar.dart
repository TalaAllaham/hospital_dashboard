import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/modules/donors_cases/presentation/controllers/donor_cases_controller.dart';
import '../const/colors.dart';

class MyAppbarWithExtra extends StatelessWidget {
  const MyAppbarWithExtra({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 9.vmin,
      padding: EdgeInsets.symmetric(horizontal: 3.vmin),
      color: ConstColors.darkBlue,
      child: Row(
        children: [
          Text(
            "حالات التبرع",
            style: TextStyle(
              color: Colors.white,
              fontSize: 7.spa,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          GetBuilder<DonorCasesController>(
            builder: (controller) {
              return Row(
                children: [
                  Text(
                    "فائض التبرع : ",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 6.5.spa,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  controller.isLoading2
                      ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                      : Text(
                    " ${controller.extraMoney ?? "0"} ل.س",
                    style: TextStyle(
                      color: Colors.amberAccent.shade200,
                      fontSize: 6.5.spa,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
