import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/formate_date.dart';
import 'package:web_project/core/core_component/my_popup.dart';
import 'package:web_project/modules/donors/data/donor_model.dart';
import 'package:web_project/modules/patients/presentation/components/patient_list_tile.dart';
import '../../../../core/const/colors.dart';
import '../controllers/donors_controllers.dart';

class DonorContainer extends GetView<DonorsController> {
  const DonorContainer({super.key,required this.donor});

  final Donor donor;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 1.5.vmin, vertical: 1.5.vmin),
      padding: EdgeInsets.symmetric(horizontal : 0.05.vmin,vertical: 2.vmin),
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
                "${donor.firstName} ${donor.fatherName} ${donor.lastName}",
                style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12.sp),
              ),
              leading: CircleAvatar(
                child: Icon(
                  Icons.person,
                  color: ConstColors.darkBlue,
                  size: 3.8.vmin,
                ),
                backgroundColor: Colors.grey.shade400,
              ),
              trailing: CircleAvatar(
                    backgroundColor: Colors.grey.shade400,
                    child: IconButton(
                      onPressed: () {
                        showDialog(
                            context: Get.context!,
                            builder: (_) => MyPopup3<DonorsController>(
                                message: "هل أنت متأكد من حذف المتبرع ؟",
                                onTap: () => controller.deleteDonor(donor.id)));},
                      icon: Icon(
                        Icons.delete,
                        color: ConstColors.red,
                        size: 3.5.vmin,
                      ),
                    ),
                  ),
              ),
            Divider(
              color: Colors.black,
              indent: 2.vmin,
              endIndent: 3.vmin,
            ),
            PatientListTile(
              title: "تاريخ الميلاد :",
              trailing: donor.birthDate,
            ),
            PatientListTile(
              title: "الجنس :",
              trailing: donor.gender =="female" ? "أنثى" : "ذكر",
            ),
            PatientListTile(
              title: "البلد :",
              trailing: donor.country,
            ),
            PatientListTile(
              title: "العنوان :",
              trailing: donor.address,
            ),
            PatientListTile(
              title: "الرقم الوطني :",
              trailing: donor.nationalNumber,
            ),
            PatientListTile(
              title: "رقم الموبايل :",
              trailing: donor.phone,
            ),
            PatientListTile(
              title: "البريد الإلكتروني :",
              trailing: donor.email,
            ),
            PatientListTile(
              title: "تاريخ الإضافة :",
              trailing: formatDate(
                DateTime.parse(donor.createdAt).subtract(const Duration(hours: 3)).toString(),
              ),
            ),
          ]),
      ),
    );
  }
}