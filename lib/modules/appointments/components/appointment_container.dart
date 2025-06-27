import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_popup.dart';
import 'package:web_project/modules/appointments/presentation/screens/edit_appointment_screen.dart';
import 'package:web_project/modules/patients/presentation/components/patient_list_tile.dart';
import 'package:web_project/modules/patients/presentation/screens/edit_patient_screen.dart';
import 'package:web_project/modules/patients/presentation/screens/patient_info_screen.dart';
import 'package:web_project/modules/specialties/presentation/components/speciality_popup.dart';
import '../../../../core/const/colors.dart';

class AppointmentContainer extends StatelessWidget {
  const AppointmentContainer({super.key});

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
        child: Column(
          children: [
            ListTile(
              title: Text(
                "محمد مهند الرفاعي",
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
                          myPopup(message: "هل أنت متأكد من حذف الموعد ؟", onTap: () {  }),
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
              title: "موعد عند الطبيب",
              trailing: "سامر الهندي",
            ),
            PatientListTile(
              title: "في يوم",
              trailing: "9/12/2025",
            ),
            PatientListTile(
              title: "في الساعة",
              trailing: "01:30",
            ),
          ],
        ),
      ),
    );
  }
  }
