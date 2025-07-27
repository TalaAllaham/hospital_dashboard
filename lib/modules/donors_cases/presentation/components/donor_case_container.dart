import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/modules/donors_cases/presentation/components/donor_case_popup.dart';
import 'package:web_project/modules/donors_cases/presentation/components/pop_ups.dart';
import 'package:web_project/modules/donors_cases/presentation/controllers/donor_cases_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/formate_date.dart';
import '../../../../core/core_component/my_popup.dart';
import '../../../patients/presentation/components/patient_list_tile.dart';
import '../../data/donor_cases_model.dart';

class DonorCaseContainer extends GetView<DonorCasesController> {

  const DonorCaseContainer({super.key, required this.donation});

  final DonorCase donation;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(2.vmin),
      margin: EdgeInsets.symmetric(horizontal: 2.vmin, vertical: 2.vmin),
      decoration: BoxDecoration(
        color: ConstColors.grey,
        borderRadius: BorderRadius.all(Radius.circular(3.vmin)),
        border: Border.all(width: .2.vmin, color: ConstColors.darkBlue),
      ),
      child: GetBuilder<DonorCasesController>(
        init: DonorCasesController(),
        builder: (controller) {
          return SingleChildScrollView(
            child: Column(
                children: [
                  ListTile(
                    leading: CircleAvatar(child: Icon(
                        Icons.info_outlined, color: Colors.white, size: 3.8.vmin),
                        backgroundColor: ConstColors.darkBlue),
                    trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.grey.shade400,
                            child: IconButton(
                                onPressed: () {
                                  controller.donation = donation;
                                  //Get.toNamed(DoctorInfoScreen.name,arguments: doctor);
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
                                  onPressed: () {
                                    controller.initData(
                                      status: donation.status!,
                                      amount: donation.amount!
                                    );
                                    controller.donation=donation;
                                    showDialog(
                                        context: context,
                                        builder: (_) =>
                                       DonorCasePopup(
                                           onTap: () {
                                             if(controller.formKey.currentState!.validate()) {
                                               controller.donationUpdate(donation.id!);
                                             }
                                           }
                                       )
                                    );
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
                                        builder: (_) => MyPopup3<DonorCasesController>(
                                            message: "هل أنت متأكد من حذف حالة التبرع ؟",
                                            onTap: () => controller.deleteDonation(donation.id!)));},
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
                      title: "تبرع للحالة :",
                      trailing: donation.disease!.patientStatus!
                  ),
                  PatientListTile(
                      title: "المتبرع :",
                      trailing: "${donation.donor!.firstName} ${donation.donor!.fatherName} ${donation.donor!.lastName} "
                  ),
                  PatientListTile(
                      title: "المبلغ :",
                      trailing: donation.amount.toString() +"\ ل.س"
                  ),
                  ListTile(
                    onTap: () => donorCasePopup(),
                    title: Text( "وصل التبرع :",
                      style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                          color: ConstColors.darkBlue
                      ),
                    ),
                    trailing: Icon(
                      Icons.ads_click_outlined,
                      //color: ConstColors.darkBlue,
                      size: 3.8.vmin,
                    ),
                  ),
                  PatientListTile(
                      title: "حالة التبرع :",
                      trailing: donation.status.toString() == "accepted" ? "مقبول" :
                      donation.status.toString() == "pending" ? "في الإنتظار" : "مرفوض"
                  ),
                  PatientListTile(
                    title: "تاريخ الإضافة :",
                    trailing: formatDate(donation.createdAt!),
                  ),
                  SizedBox(
                    height: 3.vmin,
                  ),
                  controller.isAccepting ? SizedBox(
                      width: 3.vmin,
                      height: 3.vmin,
                      child: CircularProgressIndicator(strokeWidth: 0.5.vmin,color: ConstColors.darkBlue)):
                  Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              controller.donation = donation;
                              controller.accept(donation.id!);
                            },
                            child: Text(
                              "قبول",
                              style: TextStyle(
                                fontSize: 5.spa,
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          ElevatedButton(
                                      onPressed: () {
                                        controller.reject(donation.id!);
                                      },
                                      child: Text(
                                        "رفض",
                                        style: TextStyle(
                                          fontSize: 5.spa,
                                          color: Colors.red,
                                          fontWeight: FontWeight.bold,
                            ),
                          ),
                          ),
                        ],
                      )
                ])
          );
        }
      )
    );
  }
}