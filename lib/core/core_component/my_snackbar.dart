import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../const/colors.dart';

class MySnackBar {
    static void show({
        required String message,
        Color? color,
        IconData? icon,
        Duration duration = const Duration(seconds: 3),
        SnackPosition position = SnackPosition.BOTTOM,
    }) {
        if (message.trim().isEmpty) return;
        Get.snackbar(
            '',
            '',
            snackPosition: position,
            padding:EdgeInsets.symmetric(horizontal: 2.vmin,vertical: 1.vmin),
            margin: EdgeInsets.symmetric(horizontal: 10.vmin,vertical: 1.vmin),
            backgroundColor: color ?? ConstColors.snackBarGreen,
            duration: duration,
            borderRadius: 2.vmin,
            titleText: SizedBox(
                height: 4.5.vmin,
              child: Row(
                  children: [
                      Icon(
                          icon ?? Icons.info_outline,
                          color: Colors.white,
                          size: 4.vmin,
                      ),
                      SizedBox(width: 1.vmin),
                      Expanded(
                          child: Text(
                              message,
                              style: TextStyle(
                                  fontSize: 7.spa,
                                  color: Colors.white,
                              ),
                          ),
                      ),
                  ],
              ),
            ),
        );
    }
}
