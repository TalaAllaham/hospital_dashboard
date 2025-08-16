import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/formate_date.dart';
import 'package:web_project/modules/appointments%20requests/data/model/appointments_req_model.dart';
import '../../../../core/const/colors.dart';
import '../../../patients/presentation/components/patient_list_tile.dart';
import '../controllers/app_request_controller.dart';

class AppRequestContainer extends GetView<AppRequestController> {

  final List<String> days = ['السبت', 'الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس'];
  final AppointmentsReq appRequest;

  AppRequestContainer(this.appRequest, {
    super.key,
    //required this.index,
    //required this.request,
  });

  @override
  Widget build(BuildContext context) {
      return Container(
        margin: EdgeInsets.symmetric(horizontal: 3.vmin, vertical: 1.5.vmin),
        padding: EdgeInsets.symmetric(horizontal: 2.vmin, vertical: 2.vmin),
        decoration: BoxDecoration(
          color: ConstColors.grey,
          borderRadius: BorderRadius.circular(3.vmin),
          border: Border.all(width: .2.vmin, color: ConstColors.darkBlue),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text(
                "${appRequest.patient!.firstName} ${appRequest.patient!.fatherName} ${appRequest.patient!.lastName}",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.sp),
              ),
              subtitle:  Text(formatDate(
                DateTime.parse(appRequest.createdAt!).subtract(const Duration(hours: 3)).toString(),
              )),
              leading: CircleAvatar(
                backgroundColor: ConstColors.darkBlue,
                child: Icon(Icons.person, color: Colors.white, size: 3.8.vmin),
              ),
            ),
            Divider(color: Colors.black),
            ListTile(
              title: Text("موعد عند الطبيب :", style: TextStyle(
                color: ConstColors.darkBlue,
                fontSize: 12.sp,
                fontWeight: FontWeight.bold,
              ),),
              subtitle:Text("${appRequest.doctor!.firstName} ${appRequest.doctor!.fatherName} ${appRequest.doctor!.lastName}",
                style: TextStyle(
                color: Colors.black,
                fontSize: 12.sp,
              )),
            ),
            PatientListTile(
              title: "الاختصاص :",
              trailing: appRequest.specialty!.name,
            ),
            SizedBox(height: 1.h),
          ],
        ),
      );
  }
}
