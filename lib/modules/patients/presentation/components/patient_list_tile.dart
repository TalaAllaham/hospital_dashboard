import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/const/colors.dart';

class PatientListTile extends StatelessWidget {
  const PatientListTile({
    super.key,
    required this.title,
    required this.trailing,
    this.size,
    this.leading,
  });

  final String title;
  final String trailing;
  final Widget? leading;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final textSize = size ?? 12.sp;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 2.vmin, vertical: 1.vmin),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: ConstColors.darkBlue,
              fontSize: textSize,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(width: 2.vmin),
          Expanded(
            child: Text(
              trailing,
              style: TextStyle(
                fontSize: textSize,
                color: Colors.black,
              ),
              softWrap: true,
              overflow: TextOverflow.visible,
            ),
          ),
          SizedBox(width: 4.vmin),
          leading ?? SizedBox(),
        ],
      ),
    );
  }
}
