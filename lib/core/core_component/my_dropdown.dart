import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/const/colors.dart';

class MyDropdown extends StatefulWidget {
  const MyDropdown({
    super.key,
    required this.list,
    required this.label,
    required this.onChanged,
    this.hint,
    this.size,
    this.w,
    this.validator
  });

  final List<String> list;
  final String label;
  final dynamic onChanged;
  final String? hint;
  final double? size;
  final double? w;
  final FormFieldValidator<String>? validator;


  @override
  _MyDropdownState createState() => _MyDropdownState();
}

class _MyDropdownState extends State<MyDropdown> {
  String? selectedItem;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: TextStyle(
            color: ConstColors.darkBlue,
            fontSize: widget.size ?? 14.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 1.vmin),
        SizedBox(
          width: widget.w ?? 80.vmin,
          child: DropdownButtonFormField<String>(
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
            validator: widget.validator,
            value: selectedItem,
            hint: Text(widget.hint ?? "" ,style : TextStyle(
                color: Colors.black,
              fontSize: 12.sp)),
            items: widget.list.map((item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: TextStyle(fontSize: 13.sp, color: Colors.black87),
                ),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                selectedItem = value;
              });
              widget.onChanged(value);
            },
          ),
        ),
        SizedBox(height: 1.5.vmin),
      ],
    );
  }
}
