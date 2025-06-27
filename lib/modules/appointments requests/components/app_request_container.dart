import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../core/const/colors.dart';
import '../../patients/presentation/components/patient_list_tile.dart';
import '../controllers/app_request_controller.dart';

class AppRequestContainer extends StatelessWidget {
  final int index;
  final AppointmentRequest request;
  final List<String> days = ['السبت', 'الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس'];


  AppRequestContainer({
    super.key,
    required this.index,
    required this.request,
  });

  final controller = Get.find<AppRequestController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final selectedDay = controller.selectedDates[index];
      final selectedTime = controller.selectedTimes[index];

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
                request.requester,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.sp),
              ),
              leading: CircleAvatar(
                backgroundColor: ConstColors.darkBlue,
                child: Icon(Icons.person, color: Colors.white, size: 3.8.vmin),
              ),
            ),
            Divider(color: Colors.black),
            PatientListTile(
              title: "موعد عند الطبيب",
              trailing: request.doctor,
            ),
            PatientListTile(
              title: "الاختصاص",
              trailing: request.specialty,
            ),
            SizedBox(height: 1.h),
            DropdownButtonFormField<String>(
              value: selectedDay,
              decoration: InputDecoration(labelText: 'اختر اليوم'),
              items: days
                  .map((day) => DropdownMenuItem(value: day, child: Text(day)))
                  .toList(),
              onChanged: (value) {
                if (value != null) controller.setDay(index, value);
              },
            ),
            SizedBox(height: 1.h),
            ElevatedButton(
              onPressed: () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                if (picked != null) controller.setTime(index, picked);
              },
              child: Text(selectedTime == null
                  ? 'اختر الوقت'
                  : 'الوقت: ${selectedTime.format(context)}'),
            ),
            SizedBox(height: 2.h),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  final day = selectedDay ?? 'غير محدد';
                  final time = selectedTime?.format(context) ?? 'غير محدد';
                  Get.snackbar('تم الحفظ', 'اليوم: $day - الوقت: $time');
                },
                child: Text("تأكيد الموعد"),
              ),
            )
          ],
        ),
      );
    });
  }
}
