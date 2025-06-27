import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class AppDropdown extends StatelessWidget {
  final String? value;
  final String hint;
  final List<String> items;
  final void Function(String?) onChanged;

  const AppDropdown({
    super.key,
    required this.value,
    required this.hint,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      icon: Icon(Icons.arrow_drop_down, size: 5.vmin),
      borderRadius: BorderRadius.circular(2.vmin),
      isExpanded: true,
      focusColor: Colors.transparent,
      style: TextStyle(fontSize: 6.5.spa, color: Colors.black),
      value: value,
      hint: Text(hint),
      items: items
          .map((item) => DropdownMenuItem(
        value: item,
        child: Text(item),
      ))
          .toList(),
      onChanged: onChanged,
    );
  }
}
