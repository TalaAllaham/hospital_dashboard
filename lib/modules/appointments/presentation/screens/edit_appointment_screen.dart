import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/app_button.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/core/core_component/my_drawer.dart';
import 'package:web_project/modules/appointments/presentation/controllers/appointment_controller.dart';
import 'package:web_project/modules/patients/presentation/components/patient_text_field.dart';
import '../../../../core/const/colors.dart';
import '../components/app_drop_down.dart';
import '../controllers/appointment_binding.dart';

class EditAppointmentScreen extends StatelessWidget {
  const EditAppointmentScreen({super.key});

  static const name = "/editAppointment";
  static final page = GetPage(
    name: name,
    page: () => const EditAppointmentScreen(),
    binding: AppointmentBinding(),
  );

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AppointmentController>(
      builder: (controller) => Scaffold(
        body: Row(
          children: [
            const MyDrawer(),
            Expanded(
              flex: 4,
              child: Column(
                children: [
                  MyAppbar(
                    text: "تعديل موعد",
                    backButton: IconButton(
                      onPressed: () => Get.back(),
                      icon: Icon(Icons.arrow_forward, size: 5.vmin, color: Colors.white),
                    ),
                  ),
                  Expanded(
                    child: Material( // ✅ تم إضافة هذا السطر لحل مشكلة Dropdown
                      child: SingleChildScrollView(
                        padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
PatientTextField(label: "ادخل اليوم"),
                            PatientTextField(label: "ادخل اليوم"),
                            // AppDropdown(
                            //   hint: "اختر الحالة",
                            //   value: controller.selectedStatus.value.isEmpty
                            //       ? null
                            //       : controller.selectedStatus.value,
                            //   items: ["accepted", "pending", "canceled"]
                            //       .map((status) => DropdownMenuItem<String>(
                            //     value: status,
                            //     child: Text(status),
                            //   ))
                            //       .toList(),
                            //   onChanged: (val) {
                            //     if (val == null) return;
                            //     controller.selectedStatus.value = val;
                            //     controller.update();
                            //   },
                            // ),
                            SizedBox(height: 4.h),
                            Center(
                              child: controller.isUpdating
                                  ? const CircularProgressIndicator(color: ConstColors.darkBlue)
                                  : AppButton(
                                text: "حفظ التعديلات",
                                onTap: () {
                                  // controller.updateAppointment()
                                } ,
                                width: 25.vmin,
                              ),
                            ),
                            SizedBox(height: 4.h),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
