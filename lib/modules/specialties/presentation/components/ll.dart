// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:responsive_sizer/responsive_sizer.dart';
// import '../../../../core/const/colors.dart';
// import '../../../../core/core_component/app_button.dart';
// import '../../../auth/presentation/components/auth_text_field.dart';
// import '../controllers/speciality_controller.dart';
//
// class SpecialtyPopup {
//   static final _formKey = GlobalKey<FormState>();
//   static final _nameController1 = TextEditingController();
//   static final _nameController2 = TextEditingController();
//
//   static void specialityDialog({
//     required BuildContext context,
//     required String message,
//     required String error,
//     required bool nextField,
//     required double width,
//     required double height,
//   }) {
//     final controller = Get.find<SpecialityController>();
//
//     _nameController1.clear();
//     _nameController2.clear();
//
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         backgroundColor: ConstColors.grey,
//         title: Row(
//           children: [
//             CircleAvatar(
//               backgroundColor: ConstColors.white,
//               child: Icon(Icons.edit, color: ConstColors.darkBlue),
//             ),
//             SizedBox(width: 2.vmin),
//             Text(
//               message,
//               style: TextStyle(
//                 color: ConstColors.darkBlue,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//         content: SingleChildScrollView(
//           child: Form(
//             key: _formKey,
//             child: SizedBox(
//               width: width,
//               height: height,
//               child: Column(
//                 children: [
//                   AuthTextField(
//                     width: 48.vmin,
//                     controller: _nameController1,
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return error;
//                       }
//                       return null;
//                     },
//                   ),
//                   SizedBox(height: 2.vmin),
//                   if (nextField)
//                     AuthTextField(
//                       width: 48.vmin,
//                       controller: _nameController2,
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return error;
//                         }
//                         return null;
//                       },
//                     ),
//                   SizedBox(height: 5.vmin),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       AppButton(
//                         onTap: () async {
//                           if (_formKey.currentState!.validate()) {
//                             await controller.addSpecialty(_nameController1.text);
//                             Get.back();
//                           }
//                         },
//                         text: 'إضافة',
//                         width: 12.vmin,
//                       ),
//                       AppButton(
//                         onTap: () => Get.back(),
//                         text: 'إلغاء',
//                         width: 12.vmin,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
