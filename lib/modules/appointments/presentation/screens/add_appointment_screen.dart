import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/app_button.dart';
import 'package:web_project/modules/appointments/presentation/controllers/appointment_binding.dart';
import 'package:web_project/modules/appointments/presentation/controllers/appointment_controller.dart';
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
                  Padding(
                    padding: EdgeInsets.all(4.w),
                    child:controller.isLoadingData?
                    Center(child: CircularProgressIndicator()):  Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppDropdown(
                          value: controller.selectedSpecialityId,
                          hint: "اختر الاختصاص",
                          items: controller.specialityItems,
                          onChanged: (val) {
                            controller.onSpecialitySelected(val);
                          },
                        ),
                        SizedBox(height: 2.h),
                        AppDropdown(
                          value: controller.selectedDoctorId,
                          hint: "اختر الطبيب",
                          items: controller.doctorItems,
                          onChanged: (val) {
                            controller.selectedDoctorId = val;
                            controller.update();
                          },
                        ),
                        SizedBox(height: 2.h),
                        AppDropdown(
                          value: controller.selectedPatientId,
                          hint: "اختر المريض",
                          items: controller.patientData,
                          onChanged: (val) {
                            controller.selectedPatientId = val;
                            print(controller.selectedPatientId);
                            controller.update();
                          },
                        ),
                        SizedBox(height: 2.h),
                        AppDropdown(
                          value: "",
                          hint: "اختر اليوم",
                          items: [
                          ],
                          onChanged: (val) {
                          },
                        ),
                        SizedBox(height: 2.h),
                        AppDropdown(
                          value: "",
                          hint: "اختر الوقت",
                          items: [],
                          onChanged: (val) {

                          },
                        ),
                        SizedBox(height: 4.h),
                        Center(
                          child: AppButton(
                            onTap: () {
                              // if (selectedSpecialty != null &&
                              //     selectedDoctor != null &&
                              //     selectedDay != null &&
                              //     selectedTime != null) {
                              //   MySnackBar.show(message: "تم حفظ الموعد بنجاح");
                              //   Get.back();
                              // } else {
                              //   MySnackBar.show( message: "يرجى تعبئة جميع الحقول");
                              // }
                            },
                            text: "حفظ الموعد",
                            width: 20.vmin,
                          ),
                        ),
                      ],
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

class TimeRange {
  final TimeOfDay start;
  final TimeOfDay end;

  TimeRange({required this.start, required this.end});
}
