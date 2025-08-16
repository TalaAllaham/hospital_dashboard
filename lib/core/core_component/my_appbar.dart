import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../const/colors.dart';

class MyAppbar extends StatelessWidget implements PreferredSizeWidget {
  const MyAppbar({super.key, required this.text, this.backButton,this.action=false,this.txt,this.onTap});

  final String? text;
  final String? txt;
  final VoidCallback? onTap;
  final Widget? backButton;
  final bool action;

  @override
  Size get preferredSize => Size.fromHeight(9.vmin);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 9.vmin,
      padding: EdgeInsets.symmetric(horizontal: 3.vmin),
      color: ConstColors.darkBlue,
      child: Row(
        children: [
          Text(
            text ?? "",
            style: TextStyle(
              color: Colors.white,
              fontSize: 7.spa,
            ),
          ),
          Spacer(),
          if (action)
            IconButton(
              onPressed: onTap,
              icon:Icon(Icons.calendar_month,size: 3.6.vmin,color: Colors.white)),
            SizedBox(width: 1.vmin),
            InkWell(
              onTap: onTap,
              child: Text(
                txt ?? "",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 7.spa,
                ),
              ),
            ),
          if (backButton != null) backButton!,
        ],
      ),
    );
  }
}