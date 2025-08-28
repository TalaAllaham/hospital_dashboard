import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/app_button.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/core/core_component/my_drawer.dart';
import 'package:web_project/core/core_component/my_dropdown.dart';
import 'package:web_project/modules/appointments/presentation/controllers/appointment_controller.dart';
import 'package:web_project/modules/patients/presentation/components/patient_text_field.dart';
import '../../../../core/const/colors.dart';
import '../controllers/appointment_binding.dart';

class EditAppointmentScreen extends StatelessWidget {
  const EditAppointmentScreen({super.key});

  static const name = "/edit_appointment";
  static final page = GetPage(
    name: name,
    page: () => const EditAppointmentScreen(),
    binding: AppointmentBinding(),
  );

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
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
                    text: "تعديل الموعد",
                    backButton: IconButton(
                      onPressed: () => Get.back(),
                      icon: Icon(Icons.arrow_forward, size: 5.vmin, color: Colors.white),
                    ),
                  ),
                  Form(
                    key: formKey,
                    child: Expanded(
                      child: Container(
                        margin: EdgeInsets.all(3.vmin),
                        padding: EdgeInsets.all(1.vmin),
                        decoration: BoxDecoration(
                          color: ConstColors.grey,
                          borderRadius: BorderRadius.circular(3.vmin),
                          border: Border.all(width: .2.vmin, color: ConstColors.darkBlue),
                        ),
                        child: SingleChildScrollView(
                        padding: EdgeInsets.symmetric(horizontal: 2.vmin, vertical: 2.vmin),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            PatientTextField(
                                label: "أدخل التاريخ :",
                                controller: controller.dateCont,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'هذا الحقل مطلوب !';}
                              try {
                              DateFormat("yyyy-M-d").parseStrict(value);}
                              catch (e) {
                              return "يجب أن يكون التاريخ بالشكل yyyy-m-d !";}
                              return null;
                            }),
                            PatientTextField(
                              label: "أدخل الوقت :",
                              controller: controller.timeCont,
                              validator: (value) {
                                if(value == null || value.isEmpty){
                                  return 'هذا الحقل مطلوب !';}
                              try {
                              DateFormat("HH:mm").parseStrict(value);
                              } catch (e) {
                              return "يجب أن يكون الوقت بالشكل hh:mm";}
                               return null;},
                            ),
                            MyDropdown(
                                validator: (val) {
                              if (val == null || val.isEmpty) {
                              return "هذا الحقل مطلوب !";}},
                                list: ["إعادة جدولة","مكتمل"],
                                label: "حالة الموعد :",
                                onChanged: (value) => controller.statusCont.text = value ==
                                    "إعادة جدولة" ? "rescheduled" :
                                    "done"
                            ),
                            SizedBox(height: 15.vmin),
                            Center(
                              child: controller.isUpdating
                                  ? const CircularProgressIndicator(color: ConstColors.darkBlue)
                                  :  Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AppButton(
                                    text: "حفظ",
                                    onTap: ()  {
                                      if(formKey.currentState!.validate()) {
                                        controller.updateAppointment(controller.appointment!.id);
                                      }
                                    },
                                    width: 25.vmin,
                                  ),
                                  SizedBox(width: 4.vmin),
                                  AppButton(
                                    text: "إلغاء",
                                    onTap: () => Get.back(),
                                    width: 25.vmin,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 4.h),
                          ],
                        ),
                      ),
                    ),
                  ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}