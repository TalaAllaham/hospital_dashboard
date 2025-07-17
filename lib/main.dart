import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/const/colors.dart';
import 'package:get/get.dart';

import 'modules/hospital/presentation/controllers/about_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (_, __, ___) => GetMaterialApp(
        initialBinding: BindingsBuilder(() {
          Get.put(AboutController());
        }),
        locale: const Locale('ar'),
        debugShowCheckedModeBanner: false,
        getPages: pages
      ),
    );
  }
}
