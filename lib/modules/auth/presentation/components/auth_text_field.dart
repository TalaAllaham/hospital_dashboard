import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/const/colors.dart';

class AuthTextField extends StatefulWidget {
  const AuthTextField(
      {super.key,
      this.hint,
      this.icon,
      this.keyboardType,
      this.controller,
      this.isPass = false,
      this.validator,
      this.label,
      this.onChanged,
      required this.width});

  final String? hint;
  final String? label;
  final Widget? icon;
  final bool isPass;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final double width;

  @override
  State<AuthTextField> createState() => _AppTextFormFieldState();
}

class _AppTextFormFieldState extends State<AuthTextField> {
  final FocusNode _focusNode = FocusNode();
  bool _hidden = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 3.vmin),
      child: SizedBox(
        width: widget.width,
        child: TextFormField(
          autofocus: true,
          focusNode: _focusNode,
          keyboardType: widget.keyboardType,
          obscureText: widget.isPass && _hidden,
          controller: widget.controller,
          validator: widget.validator,
          onChanged: widget.onChanged,
          cursorColor: ConstColors.darkBlue,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(horizontal: 5.vmin),
            hintText: widget.hint ?? null,
            labelText: widget.label ?? null,
            errorStyle: TextStyle(fontSize: 12.sp),
            labelStyle: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.bold,
                color: _focusNode.hasFocus
                    ? ConstColors.darkBlue
                    : ConstColors.darkBlue),
            floatingLabelBehavior: FloatingLabelBehavior.always,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5.vmin),
              borderSide:
                  BorderSide(width: 0.2.vmin, color: ConstColors.darkBlue),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5.vmin),
              borderSide:
                  BorderSide(width: 0.2.vmin, color: ConstColors.darkBlue),
            ),
            fillColor: Colors.white70,
            filled: true,
            prefixIcon: widget.icon ?? null,
            suffixIcon: widget.isPass
                ? IconButton(
                    onPressed: () {
                      _hidden = !_hidden;
                      setState(() {});
                    },
                    icon: Visibility(
                      visible: _hidden,
                      replacement: const Icon(
                        Icons.visibility,
                        size: 25,
                      ),
                      child: const Icon(
                        Icons.visibility_off,
                        size: 25,
                      ),
                    ))
                : null,
          ),
        ),
      ),
    );
  }
}
