import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/const/colors.dart';

class PatientListTile extends StatelessWidget {
  const PatientListTile({
    super.key,
    required this.title,
    required this.trailing,
    this.size,
  });

  final String title;
  final String trailing;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final textSize = size ?? 12.sp;
    return ListTile(
        title: Text(
          title,
          style: TextStyle(
            color: ConstColors.darkBlue,
            fontSize: textSize,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: Text(
          trailing,
          style: TextStyle(
            fontSize: textSize,
            color: Colors.black,
          ),
        )
    );
  }
}
