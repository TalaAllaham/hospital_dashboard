import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/app_button.dart';
import '../../../auth/presentation/components/auth_text_field.dart';

class SpecialtyPopup<T extends GetxController> extends StatelessWidget {
  final String message;
  final VoidCallback onTap;

   const SpecialtyPopup({
     super.key,
    required this.message,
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
                    message,
                    style: TextStyle(
                      color: ConstColors.darkBlue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              content: GetBuilder<T>(
                builder: (controller) {
                  final dynamic c = controller;
                  return SingleChildScrollView(
                    child: Form(
                      key: c.formKey,
                      child: SizedBox(
                        width: 45.vmin,
                        height: 35.vmin,
                        child: Column(
                              children: [
                                AuthTextField(
                                  width: 48.vmin,
                                  controller: c.nameCont,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "هذا الحقل مطلوب !";
                                    }
                                  },
                                ),
                                SizedBox(
                                  height: 10.vmin
                                ),
                                c.isLoadingSpec2 ?
                                const Center(child: CircularProgressIndicator(
                                  color: ConstColors.darkBlue,
                                )) :
                                Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                            AppButton(
                                              onTap: onTap,
                                              text: 'إضافة',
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
