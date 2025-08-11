import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/const/colors.dart';
import 'package:web_project/core/core_component/app_button.dart';
import 'package:web_project/modules/appointments/presentation/controllers/appointment_binding.dart';
import 'package:web_project/modules/appointments/presentation/controllers/appointment_controller.dart';
import 'package:web_project/modules/auth/presentation/components/auth_text_field.dart';
import '../../../../core/core_component/my_appbar.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../components/app_drop_down.dart';

class AddAppointmentScreen extends GetView<AppointmentController> {
  const AddAppointmentScreen({super.key});

  static const name = "/add-appointment";
  static final page = GetPage(
    name: name,
    page: () => const AddAppointmentScreen(),
    binding: AppointmentBinding(),
  );

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    return GetBuilder<AppointmentController>(
      init: AppointmentController() ,
      initState: (state) {
        WidgetsBinding.instance.addPostFrameCallback((_){
       controller.GetAllData();
      });},
      builder:(controller) =>  Scaffold(
        body: Row(
          children: [
            MyDrawer(),
            Expanded(
              flex: 4,
              child: Column(
                children: [
                  MyAppbar(text: "إضافة موعد",
                  backButton: IconButton(
                      onPressed: () => Get.back(),
                      icon: Icon(Icons.arrow_forward,size: 5.vmin,color: Colors.white,))
              ),
                  Form(
                    key: formKey,
                    child: Expanded(
                      child: controller.isLoadingData
                          ? const Center(child: CircularProgressIndicator(color: ConstColors.darkBlue))
                          : SingleChildScrollView(
                        padding: EdgeInsets.all(3.vmin),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            AppDropdown(
                              size: 120.vmin,
                              value: controller.selectedSpecialityId,
                              hint: "اختر الاختصاص",
                              items: controller.specialityItems,
                              onChanged: (val) {
                                controller.onSpecialitySelected(val);
                              },
                            ),
                            AppDropdown(
                              size: 120.vmin,
                              value: controller.selectedDoctorId,
                              hint: "اختر الطبيب",
                              items: controller.doctorItems,
                              onChanged: (val) {
                                controller.selectedDoctorId = val;
                                controller.update();
                              },
                            ),
                            AppDropdown(
                              size: 120.vmin,
                              value: controller.selectedPatientId,
                              hint: "اختر المريض",
                              items: controller.patientData,
                              onChanged: (val) {
                                controller.selectedPatientId = val;
                                controller.update();
                              },
                            ),
                            SizedBox(
                              height: 2.5.vmin,
                            ),
                            AuthTextField(
                              width: 120.vmin,
                              hint: "اختر اليوم",
                              controller: controller.dateCont,
                              validator: (value) {
                               if(value == null || value.isEmpty){
                               return 'هذا الحقل مطلوب !';}
                               try {
                                 DateFormat("yyyy-M-d").parseStrict(value);
                               } catch (e) {
                                 return "يجب أن يكون التاريخ بالشكل yyyy-m-d !";
                               }
                               return null;
                              },
                            ),
                            SizedBox(
                              height: 2.5.vmin,
                            ),
                            AuthTextField(
                              width: 120.vmin,
                              hint: "اختر الوقت",
                              controller: controller.timeCont,
                              validator: (value) {
                               if(value == null || value.isEmpty){
                               return 'هذا الحقل مطلوب !';}
                               try {
                                 DateFormat("HH:mm").parseStrict(value);
                               } catch (e) {
                                 return "يجب أن يكون الوقت بالشكل hh:mm";
                               }
                               return null;
                              },
                              ),
                            SizedBox(
                              height: 5.vmin,
                            ),
                            controller.isLoading2 ? CircularProgressIndicator(color: ConstColors.darkBlue) :
                            Center(
                              child: AppButton(
                                text: "حفظ الموعد",
                                width: 20.vmin,
                                onTap: () {
                                 if(formKey.currentState!.validate()){
                                   controller.storeAppointment();
                                 }
                                },
                              ),
                            ),
                          ],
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