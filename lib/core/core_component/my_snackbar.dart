import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

    class MySnackBar {
    static void show({
    required String? message,
    Color? color,
    Duration duration = const Duration(seconds: 3),
    }) {
    Get.snackbar(
    '',
    '',
    snackPosition: SnackPosition.BOTTOM,
    padding: EdgeInsets.all(2.vmin),
    margin: EdgeInsets.all(2.vmin),
    backgroundColor: color ?? Colors.green,
    duration: duration,
    titleText: Row(
    children: [
    const Icon(Icons.error_outline, color: Colors.white),
    const SizedBox(width: 8),
    Expanded(
    child: Text(
    message ?? '',
    style: TextStyle(
    fontSize: 6.spa,
    color: Colors.white,
    ),
    ),
    ),
    ],
    ),
    );
    }
    }

