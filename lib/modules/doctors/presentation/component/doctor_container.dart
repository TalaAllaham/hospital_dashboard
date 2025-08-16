import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/formate_date.dart';
import 'package:web_project/core/core_component/my_popup.dart';
import 'package:web_project/modules/doctors/presentation/screens/doctor_info_screen.dart';
import 'package:web_project/modules/doctors/presentation/screens/edit_doctor_screen.dart';
import '../../../../core/const/colors.dart';
import '../../../patients/presentation/components/patient_list_tile.dart';
import '../../data/model/doctors_model.dart';
import '../controllers/doctors_controller.dart';

class DoctorContainer extends GetView<DoctorsController> {
  const DoctorContainer({super.key,required this.doctor});

  final Doctor doctor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
        hoverColor: ConstColors.grey,
        borderRadius: BorderRadius.circular(3.vmin),
        onTap: () async{
          await controller.doctorInfo(doctor.id);
          controller.doctor = doctor;
          Get.toNamed(DoctorInfoScreen.name ,arguments: doctor);},
        child: Container(
            margin: EdgeInsets.symmetric(horizontal: 3.vmin,vertical: 1.5.vmin),
            padding: EdgeInsets.all(1.5.vmin),
            decoration: BoxDecoration(
              color: ConstColors.grey,
              borderRadius: BorderRadius.all(Radius.circular(3.vmin)),
              border: Border.all(width: .2.vmin,color: ConstColors.darkBlue),
            ),
            child: GetBuilder<DoctorsController>(
                builder: (controller) {
                  return Column(
                      children: [
                        ListTile(
                          title: Text(
                            "د.${doctor.firstName} ${doctor.fatherName} ${doctor.lastName}",
                            style: TextStyle(fontWeight: FontWeight.bold),),
                          subtitle: Text(doctor.specialty.name),
                          leading: CircleAvatar(
                              child: Icon(
                              Icons.person,
                              color: ConstColors.darkBlue, size: 4.vmin),
                              backgroundColor: Colors.grey.shade400),
                          trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CircleAvatar(
                                  backgroundColor: Colors.grey.shade400,
                                  child: IconButton(
                                      onPressed: () async {
                                        await controller.doctorInfo(doctor.id);
                                        controller.doctor = doctor;
                                        Get.toNamed(DoctorInfoScreen.name,arguments: doctor);
                                      },
                                      icon: Icon(
                                        Icons.remove_red_eye, color: Colors.black38,
                                        size: 3.5.vmin,)),
                                ),
                                SizedBox(
                                    width: 1.5.vmin
                                ),
                                CircleAvatar(
                                    backgroundColor: Colors.grey.shade400,
                                    child: IconButton(
                                        onPressed: () async{
                                          await controller.doctorInfo(doctor.id);
                                          controller.initData(
                                            firstName: doctor.firstName,
                                            fatherName: doctor.fatherName,
                                            lastName: doctor.lastName,
                                            gender: doctor.gender,
                                            birthDate: doctor.birthDate,
                                            nationalNumber: doctor.nationalNumber,
                                            address: doctor.address,
                                            phone: doctor.phone,
                                            email: doctor.email,
                                            bio: doctor.bio,
                                            experienceYears: doctor.experienceYears.toString(),
                                            licenseNumber: doctor.licenseNumber,
                                            meetCost: doctor.meetCost.toString(),
                                            shiftsBack: doctor.shifts,
                                            image: doctor.imageUrl,
                                            specialityName: doctor.specialty.name
                                          );
                                          controller.doctor = doctor;
                                          Get.toNamed(EditDoctorScreen.name,arguments: doctor);
                                        },
                                        icon: Icon(Icons.edit, color: Colors.green,
                                          size: 3.5.vmin,))),
                                SizedBox(
                                    width: 1.5.vmin
                                ),
                                CircleAvatar(
                                    backgroundColor: Colors.grey.shade400,
                                    child: IconButton(
                                        onPressed: () {
                                          showDialog(
                                              context: Get.context!,
                                              builder: (_) => MyPopup3<DoctorsController>(
                                                  message: "هل أنت متأكد من حذف الطبيب ؟",
                                                  onTap: () => controller.deleteDoctor(doctor.id)));},
                                        icon: Icon(Icons.delete,
                                            color: ConstColors.red, size: 3.5.vmin)
                                    )
                                )
                              ]),
                        ),
                        Divider(
                          color: Colors.black,
                          indent: 2.vmin,
                          endIndent: 3.vmin,
                        ),
                        PatientListTile(
                            title: "تاريخ الميلاد :",
                            trailing: doctor.birthDate
                        ),
                        PatientListTile(
                            title: " العنوان :",
                            trailing: doctor.address
                        ),
                        PatientListTile(
                            title: "الرقم الوطني :",
                            trailing: doctor.nationalNumber
                        ),
                        PatientListTile(
                            title: "رقم الهاتف :",
                            trailing: doctor.phone
                        ),
                        PatientListTile(
                            title: "البريد الإلكتروني :",
                            trailing: doctor.email
                        ),
                        PatientListTile(
                          title: "تاريخ الإضافة :",
                          trailing: formatDate(
                  DateTime.parse(doctor.createdAt).subtract(const Duration(hours: 3)).toString(),
                        )),
                      ]);
                })));
  }
}