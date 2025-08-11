import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:extended_image/extended_image.dart';

void donorCasePopup(String image) {
  showDialog(
    context: Get.context!,
    builder: (_) => Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 30.vmin,
        vertical: 10.vmin,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(2.h),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(2.h),
                child: ExtendedImage.network(
                  image,
                  fit: BoxFit.cover,
                  headers: {
                    'ngrok-skip-browser-warning': 'true',
                    "Access-Control-Allow-Origin": "*",
                    "Access-Control-Allow-Methods": "GET, POST, PUT, DELETE, OPTIONS",
                    "Access-Control-Allow-Headers": "*",
                    "Origin": "http://localhost:4048",
                    "Referer": "http://localhost:4048",
                    "User-Agent": "Mozilla/5.0 (compatible; Flutter)",
                    "Accept": "image/*",
                    "Cache-Control": "no-cache",
                    "Pragma": "no-cache",
                  },
                ),
              ),
            ),
            Positioned(
              top: 1.h,
              right: 1.h,
              child: IconButton(
                onPressed: () => Get.back(),
                icon: Icon(
                  Icons.close,
                  size: 4.w,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
