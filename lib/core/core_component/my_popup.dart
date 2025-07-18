import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/app_button.dart';
import 'package:web_project/modules/auth/data/auth_data_source.dart';
import '../const/colors.dart';

// void logOutPopup() {
//   showDialog(
//     context: Get.context!,
//     builder: (_) => Dialog(
//       child: Container(
//         height: 55.vmin,
//         width: 65.vmin,
//         decoration: BoxDecoration(
//           color: ConstColors.grey,
//           borderRadius: BorderRadius.circular(3.vmin),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Align(
//               alignment: Alignment.topRight,
//               child: IconButton(
//                 onPressed: () => Get.back(),
//                 icon: Icon(
//                   color: Colors.black,
//                   Icons.close_outlined,
//                   size: 6.vmin,
//                 ),
//               ),
//             ),
//             SizedBox( height: 2.vmin),
//             CircleAvatar(
//                 radius: 5.vmin,
//                 backgroundColor: ConstColors.darkBlue,
//                 child: Icon(
//                   Icons.warning_amber_outlined,
//                   size: 6.vmin,
//                   color: Colors.white,)),
//             SizedBox( height: 5.vmin),
//             Text(
//               "هل أنت متأكد من تسجيل الخروج ؟",
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 6.5.spa,
//               ),
//               textAlign: TextAlign.center,
//             ),
//             SizedBox(height: 8.vmin),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 AppButton(
//                     text: "نعم",
//                     onTap: () {
//                       AuthDataSource.logout();
//                     },
//                     width: 13.vmin),
//                 AppButton(
//                     text: "لا",
//                     onTap: () => Get.back(),
//                     width: 13.vmin),
//               ],
//             )
//           ],
//         ),
//       ),
//     ),
//   );
// }
void logOutPopup() {
  showDialog(
    context: Get.context!,
    builder: (_) {
      bool isLoading = false;
      return StatefulBuilder(
        builder: (context, setState) => Dialog(
          child: Container(
            height: 55.vmin,
            width: 65.vmin,
            decoration: BoxDecoration(
              color: ConstColors.grey,
              borderRadius: BorderRadius.circular(3.vmin),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    onPressed: () => Get.back(),
                    icon: Icon(
                      color: Colors.black,
                      Icons.close_outlined,
                      size: 6.vmin,
                    ),
                  ),
                ),
                SizedBox(height: 2.vmin),
                CircleAvatar(
                  radius: 5.vmin,
                  backgroundColor: ConstColors.darkBlue,
                  child: Icon(
                    Icons.warning_amber_outlined,
                    size: 6.vmin,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 5.vmin),
                Text(
                  "هل أنت متأكد من تسجيل الخروج ؟",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 6.5.spa,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8.vmin),
                isLoading
                    ? CircularProgressIndicator(color: ConstColors.darkBlue)
                    : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    AppButton(
                      text: "نعم",
                      onTap: () async {
                        setState(() => isLoading = true);
                        await AuthDataSource.logout();
                        // لو بدك ترجع للصفحة الرئيسية مثلاً:
                        Get.offAllNamed('/login'); // أو اسم مسارك الأساسي
                      },
                      width: 13.vmin,
                    ),
                    AppButton(
                      text: "لا",
                      onTap: () => Get.back(),
                      width: 13.vmin,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}


class MyPopup3<T extends GetxController> extends StatelessWidget {
  final String message;
  final VoidCallback onTap;

  const MyPopup3({
    super.key,
    required this.message,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        height: 55.vmin,
        width: 65.vmin,
        decoration: BoxDecoration(
          color: ConstColors.grey,
          borderRadius: BorderRadius.circular(3.vmin),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                onPressed: () => Get.back(),
                icon: Icon(
                  color: Colors.black,
                  Icons.close_outlined,
                  size: 6.vmin,
                ),
              ),
            ),
            SizedBox(height: 2.vmin),
            CircleAvatar(
              radius: 5.vmin,
              backgroundColor: ConstColors.darkBlue,
              child: Icon(
                Icons.warning_amber_outlined,
                size: 6.vmin,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 5.vmin),
            Text(
              message,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 6.5.spa,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8.vmin),
            GetBuilder<T>(
            builder: (controller) {
              final dynamic c = controller;
                return c.isLoadingDel
                  ? CircularProgressIndicator(
                color: ConstColors.darkBlue,
              ) : Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  AppButton(
                    text: "نعم",
                    onTap: onTap,
                    width: 13.vmin,
                  ),
                  AppButton(
                    text: "لا",
                    onTap: () => Get.back(),
                    width: 13.vmin,
                  ),
                ],
              );
            },
          ),
  ]),));
  }
}

   void showLoader() => showDialog(
  context: Get.context!,
  builder: (_) =>  const Center(
      child: CircularProgressIndicator(
        color: Colors.white,
        strokeWidth: 5,
      )
  ),
);
