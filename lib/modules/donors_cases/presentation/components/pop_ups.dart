import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/const/colors.dart';

   void donorCasePopup() => showDialog(
      context: Get.context!,
      builder: (_) => Padding(
        padding: EdgeInsets.symmetric(
             horizontal: 50.vmin,
             vertical: 10.vmin),
        child: Container(
          color: ConstColors.grey,
          child: Stack(
            children: [
              SizedBox.expand(
                  child: ExtendedImage.asset('ima.jpeg',
                  fit: BoxFit.contain,
                  mode: ExtendedImageMode.gesture),
                ),
              IconButton(
                  onPressed: ()=> Get.back() ,
                  icon: Icon(
                    Icons.close_outlined,
                    size: 7.vmin,
                    color: ConstColors.darkBlue,
                  )),
              ],
          ),
        ),
      ));
