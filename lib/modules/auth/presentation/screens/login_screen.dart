import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/const/colors.dart';
import 'package:web_project/core/core_component/app_button.dart';
import 'package:web_project/core/core_component/my_popup.dart';
import 'package:web_project/modules/auth/presentation/controllers/login/login_controller.dart';
import '../components/auth_text_field.dart';
import '../controllers/login/login_binding.dart';
import '../controllers/login/login_middleware.dart';

class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  static const name = '/';
  static final page = GetPage(
    name: name,
    page: () => const LoginScreen(),
    binding: LoginBinding(),
    middlewares: [
      LoginMiddleware(),
    ]
  );
  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    return Scaffold(
      backgroundColor: ConstColors.darkBlue,
      body: Row(
        children: [
      Expanded(
            flex: 1,
            child: Column(
              children: [
                SizedBox(height: 5.vmin),
                Image.asset("assets/logo.png",width: 20.vmin,height: 20.vmin),
                Divider(
                    indent: 5.vmin,
                    endIndent: 5.vmin
                ),
              ],
            ),
          ),
      Expanded(
      flex: 4,
      child: Container(
        color: ConstColors.skyBlue,
        height: double.infinity,
        child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                      children: [
                        SizedBox(
                          height: 15.vmin,
                        ),
                        Text("مرحباً ...",style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                          color: ConstColors.darkBlue
                        ),),
                        Text("يرجى تسجيل الدخول",style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: ConstColors.darkBlue
                        ),),
                        SizedBox(
                          height: 3.vmin,
                        ),
                        AuthTextField(
                          label: 'البريد الإلكتروني',
                          width: 110.vmin,
                          icon: const Icon(Icons.email_outlined,size: 25,),
                          keyboardType: TextInputType.emailAddress,
                          controller: controller.emailController,
                          validator: (value) {
                            if(value == null || value.isEmpty){
                              return 'البريد الإلكتروني مطلوب !';
                            }
                            if(! value.isEmail ){
                              return 'النص غير صالح !';
                            }
                          },
                        ),
                        SizedBox(
                          height: 2.vmin,
                        ),
                        AuthTextField(
                          width: 110.vmin,
                          label: 'كلمة المرور',
                          icon: const Icon(Icons.lock_outlined,size: 25,),
                          isPass: true,
                          controller: controller.passwordController,
                          validator: (String? value){
                            if(value == null || value.isEmpty){
                              return 'كلمة المرور مطلوبة !';
                            }
                            if(value.length < 6){
                              return 'كلمة المرور يجب أن تكون على الأقل 6 أحرف !';
                            }
                          },
                        ),
                        SizedBox(
                          height: 5.vmin,
                        ),
                        GetBuilder<LoginController>(
                          builder: (controller) {
                            return controller.isloading? const CircularProgressIndicator(
                              color: ConstColors.darkBlue
                            ):AppButton(
                              text: "تسجيل الدخول",
                              onTap:() async {
                                if(formKey.currentState!.validate()) {
                                  await controller.loginFucation();
                                //print(StorageHelper().token);
                                }},
                              width: 110.vmin,
                            );
                          },
                        )
                      ]),
                )))),
        ]       ),
    );
  }
}

