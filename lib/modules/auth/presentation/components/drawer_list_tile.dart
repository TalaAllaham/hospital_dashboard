import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../core/core_component/drawer_controller.dart';

class MyListTile extends StatelessWidget {
  const MyListTile({
    super.key,
    required this.title,
    required this.icon,
    required this.name,
    required this.controller,
  });

  final String title;
  final IconData icon;
  final String name;
  final Drawer2Controller controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bool isSelected = controller.selectedItem.value == name;

      return InkWell(
        onTap: () {
          controller.selectItem(name);
          Get.toNamed(name);
        },
        child: Container(
          color: isSelected ? Colors.white24 : Colors.transparent,
          child: ListTile(
            leading: Icon(icon, color: Colors.white, size: 3.7.vmin),
            title: Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 13.sp,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            trailing: isSelected
                ? const Icon(Icons.arrow_right, color: Colors.white)
                : null,
          ),
        ),
      );
    });
  }
}