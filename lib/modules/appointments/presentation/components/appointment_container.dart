import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_popup.dart';
import 'package:web_project/modules/appointments/presentation/controllers/appointment_controller.dart';
import 'package:web_project/modules/patients/presentation/components/patient_list_tile.dart';
import '../../../../core/const/colors.dart';
import '../../data/model/appointment_model.dart';
import '../screens/edit_appointment_screen.dart';

class AppointmentContainer extends StatelessWidget{
  const AppointmentContainer(this.appointments, {super.key});

  final Appointments appointments;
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
            "${appointments.patient!.firstName} ${appointments.patient!.fatherName} ${appointments.patient!.lastName}",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.sp),
                  ),
                  leading: CircleAvatar(
                    child: Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 3.8.vmin,
                    ),
                    backgroundColor: ConstColors.darkBlue,
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.grey.shade400,
                        child: IconButton(
                          onPressed: () =>
                              Get.toNamed(EditAppointmentScreen.name, arguments: {
                                'specialty': 'باطنية',
                                'doctor': 'د. أحمد',
                                'day': 'السبت',
                                'time': '9:00 AM',
                              }),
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
                                controller.deleteAppointment(appointments.id);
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
                  trailing: "${appointments.doctor!.firstName} ${appointments.doctor!.fatherName} ${appointments.doctor!.lastName} "
                ),
                PatientListTile(
                  title: "الاختصاص :",
                  trailing: appointments.specialtyId.toString()
                ),
                PatientListTile(
                  title: "في اليوم :",
                  trailing: appointments.workDay!,
                ),
                PatientListTile(
                  title: "في الساعة :",
                  trailing: appointments.workTime!,
                ),
                PatientListTile(
                  title: "كلفة الموعد :",
                  trailing: "${appointments.meetCost!.toString()} ل.س ",
                ),
                PatientListTile(
                  title: "الحالة :",
                  trailing: appointments.meetStatus!,
                ),
              ],
            );
          }
        ),
      ),
    );
  }
  }
