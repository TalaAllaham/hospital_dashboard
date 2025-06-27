import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/my_floating_button.dart';
import 'package:web_project/modules/specialties/presentation/controllers/speciality_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_appbar.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../components/speciality_popup.dart';
import '../controllers/speciality_binding.dart';

class SpecialtiesScreen extends GetView<SpecialityController> {

  const SpecialtiesScreen({super.key});

  static const name = "/Specialties";
  static final page = GetPage(
    name: name,
    page: () => const SpecialtiesScreen(),
    binding: SpecialityBinding(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          MyDrawer(),
          Expanded(
            flex: 4,
            child: Column(
              children: [
                MyAppbar(text: "الاختصاصات"),
                Expanded(
                  child: Stack(
                    children: [
                      SizedBox(
                        height: double.infinity,
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 14.vmin, vertical: 3.vmin),
                                child: Obx(() => Table(
                                      border: TableBorder.all(),
                                      columnWidths: const {
                                        0: FlexColumnWidth(0.5),
                                        1: FlexColumnWidth(0.5),
                                      },
                                      children: [
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: ConstColors.grey,
                                          ),
                                          children: [
                                            _headerCell('الاختصاص'),
                                            _headerCell('إجراءات'),
                                          ],
                                        ),
                                        ...controller.specialties
                                            .map((specialty) => TableRow(
                                                  decoration: BoxDecoration(
                                                    color: ConstColors.grey,
                                                    border: Border.all(),
                                                  ),
                                                  children: [
                                                    _dataCell(
                                                        specialty['name']),
                                                    TableCell(
                                                      child: IconButton(
                                                        icon: CircleAvatar(
                                                          backgroundColor:
                                                              Colors.white,
                                                          child: Icon(
                                                              Icons.delete,
                                                              color: Colors.red,
                                                              size: 3.5.vmin),
                                                        ),
                                                        onPressed: () {}
                                                      ),
                                                    ),
                                                  ],
                                                )),
                                      ],
                                    )),
                              ),
                            ],
                          ),
                        ),
                      ),
                      MyFloatingButton(
                        function: () => SpecialtyPopup.specialityDialog(
                            context: context,
                            onAdd: controller.addSpecialty,
                            message: " أدخل اسم الإختصاص :",
                            error: "الرجاء إدخال اسم الإختصاص",
                            height: 33.vmin,
                            width: 50.vmin,
                            nextField: false
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  TableCell _headerCell(String text) => TableCell(
        child: Padding(
          padding: EdgeInsets.all(3.vmin),
          child: Text(
            text,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
          ),
        ),
      );

  TableCell _dataCell(String text) => TableCell(
        child: Padding(
          padding: EdgeInsets.all(2.vmin),
          child: Text(
            text,
            style: TextStyle(fontSize: 15.sp),
          ),
        ),
      );
}
