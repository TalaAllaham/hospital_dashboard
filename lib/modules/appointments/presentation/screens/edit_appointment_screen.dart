import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/core_component/app_button.dart';
import '../../../../core/core_component/my_appbar.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../../../../core/core_component/my_snackbar.dart';
import '../../components/app_drop_down.dart';

class EditAppointmentScreen extends StatefulWidget {
  final String oldSpecialty;
  final String oldDoctor;
  final String oldDay;
  final String oldTime;

  const EditAppointmentScreen({
    super.key,
    required this.oldSpecialty,
    required this.oldDoctor,
    required this.oldDay,
    required this.oldTime,
  });

  static const name = "/edit-appointment";
  static final page = GetPage(
    name: name,
    page: () {
      final args = Get.arguments;
      if (args == null || args is! Map<String, dynamic>) {
        return Scaffold(
          body: Center(
            child: Text('خطأ: لم يتم تمرير بيانات الموعد'),
          ),
        );
      }
      return EditAppointmentScreen(
        oldSpecialty: args['specialty'] ?? '',
        oldDoctor: args['doctor'] ?? '',
        oldDay: args['day'] ?? '',
        oldTime: args['time'] ?? '',
      );
    },
  );

  @override
  State<EditAppointmentScreen> createState() => _EditAppointmentScreenState();
}

class _EditAppointmentScreenState extends State<EditAppointmentScreen> {
  String? selectedSpecialty;
  String? selectedDoctor;
  String? selectedDay;
  String? selectedTime;

  final List<String> specialties = ['باطنية', 'أطفال', 'أسنان'];

  final Map<String, List<String>> doctorsBySpecialty = {
    'باطنية': ['د. أحمد', 'د. فاطمة'],
    'أطفال': ['د. سامي'],
    'أسنان': ['د. لمى'],
  };

  final Map<String, List<String>> availableDaysByDoctor = {
    'د. أحمد': ['السبت', 'الاثنين'],
    'د. فاطمة': ['الأحد', 'الثلاثاء'],
    'د. سامي': ['الأربعاء'],
    'د. لمى': ['الاثنين', 'الخميس'],
  };

  final Map<String, TimeRange> doctorTimes = {
    'د. أحمد': TimeRange(start: TimeOfDay(hour: 9, minute: 0), end: TimeOfDay(hour: 12, minute: 0)),
    'د. فاطمة': TimeRange(start: TimeOfDay(hour: 10, minute: 0), end: TimeOfDay(hour: 13, minute: 0)),
    'د. سامي': TimeRange(start: TimeOfDay(hour: 8, minute: 30), end: TimeOfDay(hour: 11, minute: 0)),
    'د. لمى': TimeRange(start: TimeOfDay(hour: 11, minute: 0), end: TimeOfDay(hour: 14, minute: 0)),
  };

  List<String> get doctors => doctorsBySpecialty[selectedSpecialty] ?? [];

  List<String> get availableDays => availableDaysByDoctor[selectedDoctor] ?? [];

  List<String> get availableTimes {
    if (selectedDoctor == null) return [];
    final range = doctorTimes[selectedDoctor]!;
    return generateTimeSlots(range.start, range.end, intervalMinutes: 30);
  }

  List<String> generateTimeSlots(TimeOfDay start, TimeOfDay end,
      {int intervalMinutes = 30}) {
    final slots = <String>[];
    var current = TimeOfDay(hour: start.hour, minute: start.minute);

    while (_timeToDouble(current) < _timeToDouble(end)) {
      slots.add(current.format(context));
      current = _addMinutes(current, intervalMinutes);
    }

    return slots;
  }

  double _timeToDouble(TimeOfDay t) => t.hour + t.minute / 60.0;

  TimeOfDay _addMinutes(TimeOfDay time, int minutesToAdd) {
    final totalMinutes = time.hour * 60 + time.minute + minutesToAdd;
    return TimeOfDay(hour: totalMinutes ~/ 60, minute: totalMinutes % 60);
  }

  @override
  void initState() {
    super.initState();
    selectedSpecialty = widget.oldSpecialty.isNotEmpty ? widget.oldSpecialty : null;
    selectedDoctor = widget.oldDoctor.isNotEmpty ? widget.oldDoctor : null;
    selectedDay = widget.oldDay.isNotEmpty ? widget.oldDay : null;
    selectedTime = widget.oldTime.isNotEmpty ? widget.oldTime : null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const MyDrawer(),
          Expanded(
            flex: 4,
            child: Column(
              children: [
                MyAppbar(text: "تعديل الموعد",
                backButton: IconButton(
                    onPressed: () => Get.back(),
                    icon: Icon(Icons.arrow_forward,size: 5.vmin,color: Colors.white,))
            ),
                Padding(
                  padding: EdgeInsets.all(4.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppDropdown(
                        value: selectedSpecialty,
                        hint: "اختر الاختصاص",
                        items: specialties,
                        onChanged: (val) {
                          setState(() {
                            selectedSpecialty = val;
                            selectedDoctor = null;
                            selectedDay = null;
                            selectedTime = null;
                          });
                        },
                      ),
                      SizedBox(height: 2.h),
                      AppDropdown(
                        value: selectedDoctor,
                        hint: "اختر الطبيب",
                        items: doctors,
                        onChanged: (val) {
                          setState(() {
                            selectedDoctor = val;
                            selectedDay = null;
                            selectedTime = null;
                          });
                        },
                      ),
                      SizedBox(height: 2.h),
                      AppDropdown(
                        value: selectedDay,
                        hint: "اختر اليوم",
                        items: availableDays,
                        onChanged: (val) {
                          setState(() {
                            selectedDay = val;
                          });
                        },
                      ),
                      SizedBox(height: 2.h),
                      AppDropdown(
                        value: selectedTime,
                        hint: "اختر الوقت",
                        items: availableTimes,
                        onChanged: (val) {
                          setState(() {
                            selectedTime = val;
                          });
                        },
                      ),
                      SizedBox(height: 4.h),
                      Center(
                        child: AppButton(
                          onTap: () {
                            if (selectedSpecialty != null &&
                                selectedDoctor != null &&
                                selectedDay != null &&
                                selectedTime != null) {
                              MySnackBar.show(
                                  message: "تم تعديل الموعد بنجاح");
                              Get.back();
                            } else {
                              MySnackBar.show(
                                  message: "يرجى تعبئة جميع الحقول");
                            }
                          },
                          text: "حفظ التعديلات",
                          width: 22.vmin,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TimeRange {
  final TimeOfDay start;
  final TimeOfDay end;

  TimeRange({required this.start, required this.end});
}
