import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_popup.dart';
import 'package:web_project/core/core_component/my_snackbar.dart';
import 'package:web_project/core/storage/storage_helper.dart';
import 'package:web_project/modules/appointments/presentation/screens/appointments_screen.dart';
import 'package:web_project/modules/consultations/presentation/screens/consultations_screen.dart';
import 'package:web_project/modules/hospital/presentation/screens/about_hos_screen.dart';
import '../../modules/appointments requests/presentation/appointments_requests_screen.dart';
import '../../modules/auth/presentation/screens/login_screen.dart';
import '../../modules/cases/presentation/screens/cases_screen.dart';
import '../../modules/doctors/presentation/screens/doctors_screen.dart';
import '../../modules/donors/presentation/screens/donors_screen.dart';
import '../../modules/patients/presentation/screens/patients_screen.dart';
import '../../modules/specialties/presentation/screens/specialties_screen.dart';
import '../const/colors.dart';
import '../../modules/auth/presentation/components/drawer_list_tile.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ConstColors.darkBlue,
      height: double.infinity,
      width: 40.vmin,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            SizedBox(height: 5.vmin),
            Image.asset("assets/logo.png", width: 20.vmin, height: 20.vmin),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Divider(endIndent: 5.vmin),
                    MyListTile(
                      title: 'المرضى',
                      icon: Icons.add,
                      name: PatientsScreen.name,
                    ),
                    Divider(endIndent: 5.vmin),
                    MyListTile(
                      title: 'الأطباء',
                      icon: Icons.group,
                      name: DoctorsScreen.name,
                    ),
                    Divider(endIndent: 5.vmin),
                    MyListTile(
                      title: 'المواعيد',
                      icon: Icons.access_time_outlined,
                      name: AppointmentsScreen.name,
                    ),
                    Divider(endIndent: 5.vmin),
                    MyListTile(
                      title: 'طلبات المواعيد',
                      icon: Icons.event_note,
                      name: AppointmentsRequestsScreen.name,
                    ),
                    Divider(endIndent: 5.vmin),
                    MyListTile(
                      title: 'الاختصاصات',
                      icon: Icons.library_add_sharp,
                      name: SpecialtiesScreen.name,
                    ),
                    Divider(endIndent: 5.vmin),
                    MyListTile(
                      title: 'الاستشارات',
                      icon: Icons.checklist_rtl_rounded,
                      name: ConsultationsScreen.name,
                    ),
                    Divider(endIndent: 5.vmin),
                    MyListTile(
                      title: 'المتبرعين',
                      icon: Icons.monetization_on_outlined,
                      name: DonorsScreen.name,
                    ),
                    Divider(endIndent: 5.vmin),
                    MyListTile(
                      title: 'حالات مرضية',
                      icon: Icons.cases_outlined,
                      name: CaseScreen.name,
                    ),
                    Divider(endIndent: 5.vmin),
                    MyListTile(
                      title: 'حول المشفى',
                      icon: Icons.question_mark_outlined,
                      name: AboutHosScreen.name,
                    ),
                    Divider(endIndent: 5.vmin),
                    ListTile(
                      title: Text("تسجيل الخروج",
                        style: TextStyle(
                      color: Colors.white,
                      fontSize: 13.sp,
                    ),
              ),
                      leading: Icon(Icons.exit_to_app_outlined, color: Colors.white),
                      onTap: () {
                        myPopup(message: "هل أنت متأكد من تسجيل الخروج ؟",
                        onTap: () {
                          StorageHelper().removeToken();
                          Get.back();
                          MySnackBar.show(message: "تم تسجيل الخروج بنجاح");
                          Get.toNamed(LoginScreen.name);
                        }
                        );})
                        ],
                        )
              ),
            ),
          ],
        ),
      ),
    );
  }
}
