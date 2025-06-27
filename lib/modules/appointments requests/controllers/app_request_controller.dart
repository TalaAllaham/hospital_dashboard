import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppRequestController extends GetxController {
  var requests = <AppointmentRequest>[
    AppointmentRequest(requester: 'أحمد', doctor: 'د. محمد', specialty: 'باطنية'),
    AppointmentRequest(requester: 'سارة', doctor: 'د. فاطمة', specialty: 'جلدية'),
  ].obs;

  var selectedDates = <int, String>{}.obs;
  var selectedTimes = <int, TimeOfDay>{}.obs;

  List days = ["hhh"];
  void setDay(int index, String day) {
    selectedDates[index] = day;
  }

  void setTime(int index, TimeOfDay time) {
    selectedTimes[index] = time;
  }
}
class AppointmentRequest {
  final String requester;
  final String doctor;
  final String specialty;

  AppointmentRequest({
    required this.requester,
    required this.doctor,
    required this.specialty,
  });
}
