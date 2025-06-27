import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../const/colors.dart';

class MyAppbar extends StatelessWidget implements PreferredSizeWidget {
  const MyAppbar({super.key, required this.text, this.backButton});

  final String text;
  final Widget? backButton;

  @override
  Size get preferredSize => Size.fromHeight(9.vmin);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 9.vmin,
      padding: EdgeInsets.symmetric(horizontal: 3.vmin),
      color: ConstColors.darkBlue,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 7.spa,
            ),
          ),
          if (backButton != null) backButton!,
        ],
      ),
    );
  }
}