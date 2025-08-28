import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:extended_image/extended_image.dart';
void donorCasePopup(String image) {
  showDialog(
    context: Get.context!,
    builder: (_) => Center(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 5.vmin,
          vertical: 3.vmin,
        ),
        child: Container(
          width: 50.w,
          height: 70.h,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(2.h),
          ),
          child: Stack(
            children: [
              Center(
                child: ExtendedImage.network(
                  image,
                  fit: BoxFit.contain,
                  headers: const {
                    'ngrok-skip-browser-warning': 'true',
                  },
                ),
              ),
              Positioned(
                top: 1.h,
                right: 1.h,
                child: IconButton(
                  onPressed: () => Get.back(),
                  icon: Icon(
                    Icons.close,
                    size: 3.5.w,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
