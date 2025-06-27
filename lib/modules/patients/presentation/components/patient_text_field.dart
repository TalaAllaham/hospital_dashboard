import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/modules/auth/presentation/components/auth_text_field.dart';
import '../../../../core/const/colors.dart';

class PatientTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;

  const PatientTextField({
    super.key,
    required this.label,
    this.hint,
    this.keyboardType,
    this.controller,
    this.validator,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: ConstColors.darkBlue,
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: .1.vmin),
        AuthTextField(
            hint: hint ?? " ",
            controller: controller,
            keyboardType: keyboardType,
            validator: validator,
            onChanged: onChanged,
            width: 80.vmin),
      ],
    );
  }
}
