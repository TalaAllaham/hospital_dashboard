import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/modules/diseases/presentation/controllers/diseases_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/app_button.dart';
import '../../../../core/core_component/my_dropdown.dart';
import '../../../auth/presentation/components/auth_text_field.dart';
import '../controllers/donor_cases_controller.dart';

class DonorCasePopup extends GetView<DonorCasesController> {
  final VoidCallback onTap;

  const DonorCasePopup({
    super.key,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: ConstColors.grey,
      title: Row(
        children: [
          CircleAvatar(
            backgroundColor: ConstColors.white,
            child: Icon(Icons.edit, color: ConstColors.darkBlue),
          ),
          SizedBox(width: 2.vmin),
          Text(
            "تعديل حالة التبرع :",
            style: TextStyle(
              color: ConstColors.darkBlue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      content: GetBuilder<DonorCasesController>(
          builder: (controller) {
            return SingleChildScrollView(
                child: Form(
                    key: controller.formKey,
                    child: SizedBox(
                      width: 50.vmin,
                      height: 45.vmin,
                      child: Column(
                          children: [
                            Align(
                                alignment: Alignment.topRight,
                                child: Text("المبلغ :",style: TextStyle(fontSize: 13.sp, color: ConstColors.darkBlue,fontWeight: FontWeight.bold),)),
                            AuthTextField(
                              width: 48.vmin,
                              controller: controller.amountCont,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "هذا الحقل مطلوب !";
                                }
                              },
                            ),
                            SizedBox(height: 1.5.vmin),
                            MyDropdown(
                              size: 13.sp,
                              hint: controller.statusCont.text == "accepted" ? "مقبول" :
                              controller.statusCont.text == "rejected" ? "مرفوض": "في الانتظار",
                              list: ["مقبول" , "في الانتظار", "مرفوض"],
                              label: "حالة التبرع :",
                              onChanged: (val) {
                                controller.statusCont.text = val == "مقبول" ? "accepted" :
                                controller.statusCont.text = val == "مرفوض" ? "rejected": "pending";
                                controller.update();
                              },
                            ),
                            SizedBox(
                                height: 2.vmin
                            ),
                            controller.isLoadingDonation2 ?
                            const Center(child: CircularProgressIndicator(
                              color: ConstColors.darkBlue,
                            )) :
                            Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  AppButton(
                                    onTap: onTap,
                                    text: 'تعديل',
                                    width: 12.vmin,
                                  ),
                                  AppButton(
                                    onTap: () => Get.back(),
                                    text: 'إلغاء',
                                    width: 12.vmin,
                                  )
                                ]),
                          ]),
                    )));
          }
      ),
    );
  }}