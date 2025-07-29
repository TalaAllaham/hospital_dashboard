import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../const/colors.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.text,
    required this.onTap,
    this.width,
    this.color

  });

  final String text;
  final VoidCallback onTap;
  final double? width;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        child: Center(
          child: Text(
              text,
              style: TextStyle(
              fontSize: 6.spa,
              color: Colors.white
          ))),
        width: width?? 13.vmin,
        height: 7.vmin,
        decoration: BoxDecoration(
          border: Border.all(),
          borderRadius: BorderRadius.circular(10.vmin),
          color: color ?? ConstColors.darkBlue,
        ),
      ),
    );
  }
}
