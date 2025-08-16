import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/formate_date.dart';
import 'package:web_project/modules/consultations/data/consultations_model.dart';
import 'package:web_project/modules/consultations/presentation/controllers/consultations_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_popup.dart';
import '../../../patients/presentation/components/patient_list_tile.dart';

class ConsultationContainer extends StatelessWidget {
  const ConsultationContainer({super.key, required this.consultation});

  final ConsultationsModel consultation;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 2.vmin, vertical: 3.vmin),
      padding: EdgeInsets.all(1.vmin),
      decoration: BoxDecoration(
        color: ConstColors.grey,
        borderRadius: BorderRadius.all(Radius.circular(3.vmin)),
        border: Border.all(width: .2.vmin, color: ConstColors.darkBlue),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text("${consultation.patient!.firstName } ${consultation.patient!.fatherName } ${ consultation.patient?.lastName}",style:
                TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12.sp
                ),),
              leading: CircleAvatar(
                child: Icon(
                    Icons.person,
                    color: ConstColors.darkBlue, size: 4.5.vmin),
                backgroundColor: Colors.grey.shade400,
              ),
              subtitle: Text("${consultation.specialty?.name}",style: TextStyle(fontSize: 6.spa),),
              trailing: CircleAvatar(
                radius: 3.vmin,
                backgroundColor: Colors.grey.shade400,
                child: GetBuilder<ConsultationsController>(
                  builder: (controller) {
                    return IconButton(
                      onPressed: () {
                        showDialog(
                            context: Get.context!,
                            builder: (_) => MyPopup3<ConsultationsController>(
                                message: "هل أنت متأكد من حذف الاستشارة؟",
                                onTap: () => controller.deleteConsultation(consultation.id!)));},
                        icon: Icon(
                        Icons.delete,
                        color: ConstColors.red,
                        size: 4.vmin,
                      ),
                    );
                  }
                ),
              ),
            ),
            Divider(
              indent: 2.vmin,
              endIndent: 2.vmin,
              color: Colors.black,
            ),
            PatientListTile(
            trailing: formatDate(
              DateTime.parse(consultation.createdAt!).subtract(const Duration(hours: 3)).toString(),
            ), title: '',
            ),
            ListTile(
              title: Text("الاستشارة :",
                style:
                TextStyle(
                fontSize: 6.spa,
                  color: ConstColors.darkBlue,
                  fontWeight: FontWeight.bold,
              ),),
              subtitle: Text( consultation.question!,
                style:
                TextStyle(
                  fontSize: 6.spa
                ),),
            )
          ],
        ),
      ),
    );
  }
}