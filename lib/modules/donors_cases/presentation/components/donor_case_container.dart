import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/modules/donors_cases/presentation/components/pop_ups.dart';
import 'package:web_project/modules/donors_cases/presentation/components/donor_case_popup.dart';
import 'package:web_project/modules/donors_cases/presentation/controllers/donor_cases_controller.dart';
import 'package:web_project/modules/donors_cases/presentation/screens/donor_cases_info_screen.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/formate_date.dart';
import '../../../../core/core_component/my_popup.dart';
import '../../../patients/presentation/components/patient_list_tile.dart';
import '../../data/donor_cases_model.dart';


class DonorCaseContainer extends StatefulWidget {
  const DonorCaseContainer({super.key, required this.donation});

  final DonorCase donation;

  @override
  State<DonorCaseContainer> createState() => _DonorCaseContainerState();
}

class _DonorCaseContainerState extends State<DonorCaseContainer> {
  final controller = Get.find<DonorCasesController>();

  bool isRejecting = false;

  @override
  Widget build(BuildContext context) {
    final donation = widget.donation;
    return InkWell(
      hoverColor: ConstColors.grey,
      borderRadius: BorderRadius.circular(3.vmin),
      onTap: () {
        controller.donation = donation;
        Get.toNamed(DonorCasesInfoScreen.name, arguments: {'donation': donation});
      },
      child: Container(
        padding: EdgeInsets.all(2.vmin),
        margin: EdgeInsets.symmetric(horizontal: 2.vmin, vertical: 2.vmin),
        decoration: BoxDecoration(
          color: ConstColors.grey,
          borderRadius: BorderRadius.all(Radius.circular(3.vmin)),
          border: Border.all(width: .2.vmin, color: ConstColors.darkBlue),
        ),
        child: SingleChildScrollView(
              child: Column(
                children: [
                  ListTile(
                    leading: CircleAvatar(
                      child: Icon(Icons.info_outlined, color: Colors.white, size: 3.8.vmin),
                      backgroundColor: ConstColors.darkBlue,
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.grey.shade400,
                          child: IconButton(
                            onPressed: () {
                              controller.donation = donation;
                              Get.toNamed(DonorCasesInfoScreen.name, arguments: {'donation': donation});
                            },
                            icon: Icon(Icons.remove_red_eye, color: Colors.black38, size: 3.5.vmin),
                          ),
                        ),
                        SizedBox(width: 1.5.vmin),
                        CircleAvatar(
                          backgroundColor: Colors.grey.shade400,
                          child: IconButton(
                            onPressed: () {
                              controller.initData(
                                status: donation.status!,
                                amount: donation.amount!,
                              );
                              controller.donation = donation;
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return GetBuilder<DonorCasesController>(
                                    builder: (controller) {
                                      return DonorCasePopup(
                                        onSubmit: () {
                                          if (controller.formKey.currentState!.validate())
                                          {controller.donationUpdate(donation.id!);}},
                                        showStatusDropdown: true,
                                        isLoading: controller.isLoadingDonation2,
                                        text: "تعديل حالة التبرع :",
                                      );
                                    }
                                  );
                                },
                              );
                            },
                            icon: Icon(Icons.edit, color: Colors.green, size: 3.5.vmin),
                          ),
                        ),
                        SizedBox(width: 1.5.vmin),
                        CircleAvatar(
                          backgroundColor: Colors.grey.shade400,
                          child: IconButton(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (_) => MyPopup3<DonorCasesController>(
                                  message: "هل أنت متأكد من حذف حالة التبرع ؟",
                                  onTap: () => controller.deleteDonation(donation.id!),
                                ),
                              );
                            },
                            icon: Icon(Icons.delete, color: ConstColors.red, size: 3.5.vmin),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(color: Colors.black, indent: 2.vmin, endIndent: 3.vmin),
                  PatientListTile(title: "تبرع للحالة :", trailing: donation.disease!.patientStatus!),
                  PatientListTile(
                      title: "حالة الحالة المرضية :",
                      trailing: donation.disease!.donationStatus! == "completed" ? "اكتملت" : "في الإنتظار"),
                  PatientListTile(
                    title: "المتبرع :",
                    trailing:
                    "${donation.donor!.firstName} ${donation.donor!.fatherName} ${donation.donor!.lastName}",
                  ),
                  PatientListTile(title: "المبلغ :", trailing: "${donation.amount} ل.س"),
                  ListTile(
                    onTap: () => donorCasePopup(donation.imageUrl!),
                    title: Text(
                      "وصل التبرع :",
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                        color: ConstColors.darkBlue,
                      ),
                    ),
                    trailing: Icon(Icons.ads_click_outlined, size: 3.8.vmin),
                  ),
                  PatientListTile(
                    title: "حالة التبرع :",
                    trailing: donation.status == "accepted"
                        ? "مقبول"
                        : donation.status == "pending"
                        ? "في الإنتظار"
                        : "مرفوض",
                  ),
                  PatientListTile(
                    title: "تاريخ الإضافة :",
                    trailing: formatDate(
                      DateTime.parse(donation.createdAt!).subtract(const Duration(hours: 3)).toString(),
                    ),
                  ),
                  SizedBox(height: 8.vmin),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          controller.initData(
                            amount: donation.amount!,
                            status: donation.status!,
                          );
                          controller.donation = donation;
                          showDialog(
                            context: context,
                            builder: (context) {
                              return GetBuilder<DonorCasesController>(
                                builder: (controller) {
                                  return DonorCasePopup(
                                    text: "أدخل المبلغ :",
                                    showStatusDropdown: false,
                                    isLoading: controller.isAccepting,
                                    onSubmit: () {
                                      if (controller.formKey.currentState!.validate()) {
                                        controller.accept(donation.id!);
                                      }
                                    },
                                  );
                                }
                              );
                            },
                          );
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
                      isRejecting
                          ? SizedBox(
                        width: 3.vmin,
                        height: 3.vmin,
                        child: CircularProgressIndicator(
                          strokeWidth: 0.5.vmin,
                          color: ConstColors.darkBlue,
                        ),
                      )
                          : ElevatedButton(
                        onPressed: () async {
                          setState(() => isRejecting = true);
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
                  ),
                ],
              ),
            )
      ),
    );
  }
}
