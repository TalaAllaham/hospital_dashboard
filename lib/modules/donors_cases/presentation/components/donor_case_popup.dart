import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/modules/donors_cases/presentation/controllers/donor_cases_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/app_button.dart';
import '../../../../core/core_component/my_dropdown.dart';
import '../../../auth/presentation/components/auth_text_field.dart';


class DonorCasePopup extends StatelessWidget {
  final VoidCallback onSubmit;
  final String text;

  final bool showStatusDropdown;
  final bool isLoading;

  const DonorCasePopup({
    super.key,
    required this.onSubmit,
    this.showStatusDropdown = true,
    this.isLoading = false,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DonorCasesController>();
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
                text,
                style: TextStyle(
                  color: ConstColors.darkBlue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Form(
              key: controller.formKey,
              child: SizedBox(
                width: 50.vmin,
                child: Column(
                  children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: Text(
                          "المبلغ :",
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: ConstColors.darkBlue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      AuthTextField(
                        width: 48.vmin,
                        controller: controller.amountCont,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "هذا الحقل مطلوب !";
                          }
                          if(!value.isNum){
                            return "هذا الحقل يجب أن يكون رقم !";
                          }
                        },
                      ),
                      SizedBox(height: 1.5.vmin),
                    if (showStatusDropdown) ...[
                      MyDropdown(
                        w: 48.vmin,
                        size: 13.sp,
                        hint: controller.statusCont.text == "accepted"
                            ? "مقبول"
                            : controller.statusCont.text == "rejected"
                            ? "مرفوض"
                            : "في الانتظار",
                        list: ["مقبول", "في الانتظار", "مرفوض"],
                        label: "حالة التبرع :",
                        onChanged: (val) {
                          controller.statusCont.text = val == "مقبول"
                              ? "accepted"
                              : val == "مرفوض"
                              ? "rejected"
                              : "pending";
                        },
                      ),
                      SizedBox(height: 2.vmin),
                    ],
                    isLoading ? const Center(
                      child: CircularProgressIndicator(
                        color: ConstColors.darkBlue,
                      ),
                    )
                        : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        AppButton(
                          onTap: onSubmit,
                          text: 'موافق',
                          width: 12.vmin,
                        ),
                        AppButton(
                          onTap: () => Get.back(),
                          text: 'إلغاء',
                          width: 12.vmin,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }
}