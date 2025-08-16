import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../core/const/colors.dart';


class AppDropdown extends StatelessWidget {
  final String? value;
  final String? label;
  final String hint;
  final double? size;
  final List<DropdownMenuItem<String>> items;
  final void Function(String?) onChanged;
  final FormFieldValidator<String>? validator;


  const AppDropdown({
    super.key,
    required this.value,
    required this.hint,
    required this.items,
    required this.onChanged,
    this.label,
    this.size,
    this.validator
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      Text(
      label ?? "",
      style: TextStyle(
        color: ConstColors.darkBlue,
        fontSize: 14.sp,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 1.vmin),
    SizedBox(
      width: size ?? 80.vmin,
      child: DropdownButtonFormField<String>(
        validator: validator,
        icon: Icon(Icons.arrow_drop_down, size: 5.vmin),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 1.5.vmin, horizontal: 3.vmin),
          fillColor: Colors.white70,
          filled: true,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5.vmin),
            borderSide: BorderSide(color: ConstColors.darkBlue, width: 0.2.vmin),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5.vmin),
            borderSide: BorderSide(color: ConstColors.darkBlue, width: 0.2.vmin),
          ),
        ),
        value: value,
        hint: Text(hint,style: TextStyle(color: Colors.black87,
          fontSize: 12.sp)),
        items: items,
        onChanged: onChanged,
      ),
    ),
    SizedBox(height: 2.vmin),
    ]
    );
  }
}
