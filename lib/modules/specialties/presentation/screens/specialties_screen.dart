import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/modules/specialties/presentation/controllers/speciality_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_appbar.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../../../../core/core_component/my_floating_button.dart';
import '../../../../core/core_component/my_popup.dart';
import '../components/speciality_popup.dart';
import '../controllers/speciality_binding.dart';

class SpecialtiesScreen extends GetView<SpecialityController> {
  const SpecialtiesScreen({super.key});

  static const name = "/Specialities";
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
                child: SizedBox(
                  height: double.infinity,
                  child: GetBuilder<SpecialityController>(
                    initState: (state) {
                     WidgetsBinding.instance.addPostFrameCallback(
                      (_) => controller.specialities());},
                    builder: (controller) {
                      return Stack(
                        children:[
                          SingleChildScrollView(
                          child:
                              controller.isLoadingSpec ?
                              const Center(child: CircularProgressIndicator(
                                color: ConstColors.darkBlue)
                              ):
                                  Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 20.vmin, vertical: 3.vmin),
                                  child: Table(
                                    border: TableBorder.all(),
                                    columnWidths: const {
                                      0: FlexColumnWidth(0.75),
                                      1: FlexColumnWidth(0.4),
                                      2: FlexColumnWidth(0.4),
                                    },
                                    children: [
                                      TableRow(
                                        decoration: const BoxDecoration(color: ConstColors.grey),
                                        children: [
                                          _headerCell('الاختصاص'),
                                          _headerCell('حذف الاختصاص'),
                                          _headerCell('تعديل الاختصاص'),
                                        ],
                                      ),
                                      ...controller.data!.map(
                                            (specialty) => TableRow(
                                          decoration: const BoxDecoration(color: ConstColors.grey),
                                          children: [
                                            _dataCell(specialty.name),
                                            TableCell(
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.delete,
                                                  color: Colors.red,
                                                  size: 5.vmin,
                                                ),
                                                onPressed: () {
                                                 showDialog(
                                                 context: Get.context!,
                                                 builder: (_) => MyPopup3<SpecialityController>(
                                                 message: "هل أنت متأكد من حذف الاختصاص ؟",
                                                 onTap: () => controller.deleteSpeciality(specialty.id)));
                                                },
                                              ),
                                            ),
                                            TableCell(
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.edit,
                                                  color: Colors.green,
                                                  size: 5.vmin,
                                                ),
                                                  onPressed: () {
                                                  controller.initData(name: specialty.name);
                                                    showDialog(
                                                      context: context,
                                                      builder: (_) => SpecialtyPopup<SpecialityController>(
                                                        message: "أدخل اسم الاختصاص",
                                                        onTap: ()=> controller.specialityUpdate(specialty.id),
                                                      ),
                                                    );
                                                  }

                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                          ),
                          Positioned(
                              right: 5.vmin,
                              bottom: 5.vmin,
                              child: MyFloatingButton(
                              function: ()  {
                                controller.clearAllFields();
                                showDialog(
                                    context: context,
                                    builder: (_) => SpecialtyPopup<SpecialityController>(
                                  message: "أدخل اسم الاختصاص",
                                  onTap: (){
                                    controller.storeSpeciality();
                                  }
                                ));
                              }),
                      )
                     ]);
                    }
                  ),
             ),
            ),
          ])
          ),
      ]),
    );
  }

  TableCell _headerCell(String text) => TableCell(
    child: Padding(
      padding: EdgeInsets.all(3.vmin),
      child: Text(
        text,
        style: TextStyle(color: ConstColors.darkBlue,fontWeight: FontWeight.bold, fontSize: 13.sp),
      ),
    ),
  );

  TableCell _dataCell(String name) => TableCell(
    child: Padding(
      padding: EdgeInsets.all(2.vmin),
      child: Text(
        name,
        style: TextStyle(fontSize: 13.sp,fontWeight: FontWeight.normal),
      ),
    ),
  );
}
