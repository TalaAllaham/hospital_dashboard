import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/modules/diseases/presentation/controllers/diseases_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/app_button.dart';
import '../../../../core/core_component/my_dropdown.dart';
import '../../../auth/presentation/components/auth_text_field.dart';

class DiseasePopup extends GetView<DiseasesController> {
  final VoidCallback onTap;

  const DiseasePopup({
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
            "تعديل الحالة المرضية :",
            style: TextStyle(
              color: ConstColors.darkBlue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      content: GetBuilder<DiseasesController>(
          builder: (controller) {
            return SingleChildScrollView(
                child: Form(
                    key: controller.formKey,
                    child: SizedBox(
                      width: 50.vmin,
                      height: 60.vmin,
                      child: Column(
                          children: [
                            Align(
                              alignment: Alignment.topRight,
                                child: Text("المبلغ المطلوب :",style: TextStyle(fontSize: 13.sp, color: ConstColors.darkBlue,fontWeight: FontWeight.bold),)),
                            AuthTextField(
                              width: 48.vmin,
                              controller: controller.neededAmountCont,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "هذا الحقل مطلوب !";
                                }
                              },
                            ),
                            SizedBox(height: 1.5.vmin),
                            MyDropdown(
                              size: 13.sp,
                              hint: controller.donationStatusCont.text == "completed" ? "اكتملت" : "في الإنتظار",
                              list: ["اكتملت" , "في الإنتظار"],
                              label: "حالة الحالة المرضية :",
                              onChanged: (val) {
                                controller.donationStatusCont.text = val == "اكتملت" ? "completed" : "pending";
                                controller.update();
                              },
                            ),
                            SizedBox(
                                height: 2.vmin
                            ),
                            MyDropdown(
                              size: 13.sp,
                              hint: controller.isShownCont ==0 ? "نعم" : "لا",
                              list: ["نعم" , "لا"],
                              label: "الحالة مرئية :",
                              onChanged: (val) {
                                controller.isShownCont.text = val;
                                controller.update();
                          },
                      ),
                            SizedBox(
                                height: 2.vmin
                            ),
                            controller.isLoadingDisease2 ?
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
