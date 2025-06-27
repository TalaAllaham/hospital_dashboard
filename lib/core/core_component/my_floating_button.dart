import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../const/colors.dart';

class MyFloatingButton extends StatelessWidget {
  const MyFloatingButton({super.key, required this.function});

  final VoidCallback function;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      shape: OutlineInputBorder(
        borderSide: BorderSide(),
        borderRadius: BorderRadius.circular(3.vmin),
      ),
      onPressed: function,
      backgroundColor: ConstColors.darkBlue,
      icon: Icon(
        Icons.add,
        color: Colors.white,
        size: 4.5.vmin,
      ),
      splashColor: ConstColors.grey,
      label: Text(
        "إضافة",
        style: TextStyle(color: Colors.white, fontSize: 5.5.spa),
      ),
    );
  }
}
