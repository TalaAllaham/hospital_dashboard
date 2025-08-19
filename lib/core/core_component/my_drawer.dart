import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/drawer_controller.dart';
import 'package:web_project/core/core_component/my_popup.dart';
import 'package:web_project/modules/appointments/presentation/screens/appointments_screen.dart';
import 'package:web_project/modules/consultations/presentation/screens/consultations_screen.dart';
import '../../modules/diseases/presentation/screens/diseases_screen.dart';
import '../../modules/doctors/presentation/screens/doctors_screen.dart';
import '../../modules/donors/presentation/screens/donors_screen.dart';
import '../../modules/donors_cases/presentation/screens/donors_cases_screen.dart';
import '../../modules/patients/presentation/screens/patients_screen.dart';
import '../../modules/specialties/presentation/screens/specialties_screen.dart';
import '../const/colors.dart';
import '../../modules/auth/presentation/components/drawer_list_tile.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final drawerController = Get.put(Drawer2Controller());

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
                      icon: Icons.group,
                      name: PatientsScreen.name,
                      controller: drawerController,
                    ),
                    Divider(endIndent: 5.vmin),
                    MyListTile(
                      controller: drawerController,
                      title: 'الأطباء',
                      icon: Icons.health_and_safety,
                      name: DoctorsScreen.name,
                    ),
                    Divider(endIndent: 5.vmin),
                    MyListTile(
                      title: 'المتبرعين',
                      icon: Icons.volunteer_activism,
                      name: DonorsScreen.name,
                      controller: drawerController,
                    ),
                    Divider(endIndent: 5.vmin),
                    MyListTile(
                      title: 'المواعيد',
                      icon: Icons.access_time_outlined,
                      name: AppointmentsScreen.name,
                      controller: drawerController,
                    ),
                    Divider(endIndent: 5.vmin),
                    MyListTile(
                      title: 'الاختصاصات',
                      icon: Icons.library_add_sharp,
                      name: SpecialtiesScreen.name,
                      controller: drawerController,
                    ),
                    Divider(endIndent: 5.vmin),
                    MyListTile(
                      title: 'الاستشارات',
                      icon: Icons.checklist_rtl_rounded,
                      name: ConsultationsScreen.name,
                      controller: drawerController,
                    ),
                    Divider(endIndent: 5.vmin),
                    MyListTile(
                      title: 'حالات التبرع',
                      icon: Icons.monetization_on_outlined,
                      name: DonorsCasesScreen.name,
                      controller: drawerController,
                    ),
                    Divider(endIndent: 5.vmin),
                    MyListTile(
                      title: 'حالات مرضية',
                      icon: Icons.medical_services_rounded,
                      name: DiseasesScreen.name,
                      controller: drawerController,
                    ),
                    Divider(endIndent: 5.vmin),
                    ListTile(
                      title: Text(
                        "تسجيل الخروج",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13.sp,
                        ),
                      ),
                      leading: const Icon(Icons.exit_to_app_outlined, color: Colors.white),
                      onTap: () {
                        logOutPopup();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
