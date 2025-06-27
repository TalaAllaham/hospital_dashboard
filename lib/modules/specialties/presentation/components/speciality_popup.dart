import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/app_button.dart';
import '../../../auth/presentation/components/auth_text_field.dart';

class SpecialtyPopup {
  static final _formKey = GlobalKey<FormState>();
  static final _nameController1 = TextEditingController();
  static final _nameController2 = TextEditingController();

  static void specialityDialog({
    required BuildContext context,
    required void Function(String name1, String name2) onAdd,
    required String message,
    required String error,
    required bool nextField,
    required double width,
    required double height,
  }) {
    _nameController1.clear();
    _nameController2.clear();

    showDialog(
      context: context,
      builder: (context) =>
          AlertDialog(
            backgroundColor: ConstColors.grey,
            title: Row(
              children: [
                CircleAvatar(
                  backgroundColor: ConstColors.white,
                  child: Icon(Icons.edit, color: ConstColors.darkBlue),
                ),
                SizedBox(width: 2.vmin),
                Text(
                  message,
                  style: TextStyle(
                    color: ConstColors.darkBlue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            content: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: SizedBox(
                  width: width,
                  height: height,
                  child: Column(
                    children: [
                      AuthTextField(
                        width: 48.vmin,
                        controller: _nameController1,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return error;
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                          height: 2.vmin
                      ),
                      if( nextField == true)
                      AuthTextField(
                        width: 48.vmin,
                        controller: _nameController2,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return error;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 5.vmin),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          AppButton(
                            onTap: () {
                              if (_formKey.currentState!.validate()) {
                                onAdd(_nameController1.text,_nameController2.text);
                                Get.back();
                              }
                            },
                            text: 'إضافة',
                            width: 12.vmin,
                          ),
                          AppButton(
                            onTap: () => Get.back(),
                            text: 'إلغاء',
                            width: 12.vmin,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
    );
  }
}