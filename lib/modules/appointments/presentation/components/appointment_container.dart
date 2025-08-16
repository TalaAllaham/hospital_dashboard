import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_popup.dart';
import 'package:web_project/modules/patients/presentation/components/patient_list_tile.dart';
import '../../../../core/const/colors.dart';
import '../../data/model/appointment_model.dart';
import '../controllers/appointment_controller.dart';
import '../screens/edit_appointment_screen.dart';

class AppointmentContainer extends GetView<AppointmentController>{
  const AppointmentContainer(this.appointment, {super.key});

  final Appointments appointment;
  
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 3.vmin, vertical: 1.5.vmin),
      padding: EdgeInsets.symmetric(horizontal: .5.vmin, vertical: 2.vmin),
      decoration: BoxDecoration(
        color: ConstColors.grey,
        borderRadius: BorderRadius.all(Radius.circular(3.vmin)),
        border: Border.all(width: .2.vmin, color: ConstColors.darkBlue),
      ),
      child: SingleChildScrollView(
        child: GetBuilder<AppointmentController>(
          builder: (controller) {
            return Column(
              children: [
                ListTile(
                  title: Text(
            "${appointment.patient!.firstName} ${appointment.patient!.fatherName} ${appointment.patient!.lastName}",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.sp),
                  ),
                  leading: CircleAvatar(
                    child: Icon(
                      Icons.person,
                      color: ConstColors.darkBlue,
                      size: 4.vmin,
                    ),
                    backgroundColor: Colors.grey.shade400,
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.grey.shade400,
                        child: IconButton(
                          onPressed: () {
                            controller.initData(
                                workDay: appointment.workDay!,
                                workTime: appointment.workTime!.substring(0,5),
                                status: appointment.meetStatus! == "scheduled" ? "مجدول" :
                                appointment.meetStatus! == "done" ? "مكتمل" :
                                appointment.meetStatus! == "rescheduled" ? "إعادة جدولة" :
                                appointment.meetStatus! == "rejected" ? "مرفوض" : "مقبول",
                            );
                            controller.appointment = appointment;
                            Get.toNamed(EditAppointmentScreen.name,arguments: appointment);
                          },
                          icon: Icon(
                            Icons.edit,
                            color: Colors.green,
                            size: 3.5.vmin,
                          ),
                        ),
                      ),
                      SizedBox(width: 2.5.vmin),
                      CircleAvatar(
                        backgroundColor: Colors.grey.shade400,
                        child: IconButton(
                          onPressed: () =>
                          showDialog(
                            context: Get.context!,
                            builder: (_) =>
                              MyPopup3<AppointmentController>(
                              message: "هل أنت متأكد من حذف الموعد ؟",
                              onTap: () {
                                controller.deleteAppointment(appointment.id);
                              })),
                          icon: Icon(
                            Icons.delete,
                            color: ConstColors.red,
                            size: 3.5.vmin,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(
                  color: Colors.black,
                  indent: 2.vmin,
                  endIndent: 3.vmin,
                ),
                PatientListTile(
                  title: "موعد عند الطبيب :",
                  trailing: "${appointment.doctor!.firstName} ${appointment.doctor!.fatherName} ${appointment.doctor!.lastName} "
                ),
                PatientListTile(
                  title: "الاختصاص :",
                  trailing: appointment.specialty!.name
                ),
                PatientListTile(
                  title: "في اليوم :",
                  trailing: appointment.workDay!,
                ),
                PatientListTile(
                  title: "في الساعة :",
                  trailing: appointment.workTime!.substring(0,5),
                ),
                PatientListTile(
                  title: "كلفة الموعد :",
                  trailing: "${appointment.meetCost!.toString()} ل.س ",
                ),
                PatientListTile(
                  title: "الحالة :",
                  trailing: appointment.meetStatus! == "scheduled" ? "مجدول" :
                  appointment.meetStatus! == "done" ? "مكتمل" :
                  appointment.meetStatus! == "rescheduled" ? "إعادة جدولة" :
                  appointment.meetStatus! == "rejected" ? "مرفوض" : "مقبول",
                ),
              ],
            );
          }
        ),
      ),
    );
  }
  }
