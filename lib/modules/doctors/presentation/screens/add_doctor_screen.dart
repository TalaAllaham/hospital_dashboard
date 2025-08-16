import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/core/core_component/app_button.dart';
import 'package:web_project/core/core_component/my_appbar.dart';
import 'package:web_project/core/storage/storage_helper.dart';
import 'package:web_project/modules/appointments/presentation/components/app_drop_down.dart';
import 'package:web_project/modules/doctors/presentation/controllers/doctors_controller.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_drawer.dart';
import '../../../../core/core_component/my_dropdown.dart';
import '../../../patients/presentation/components/patient_text_field.dart';

class AddDoctorScreen extends GetView<DoctorsController> {
  const AddDoctorScreen({super.key});

  static const name = "/adddoctor";
  static final page = GetPage(
    name: name,
    page: () => const AddDoctorScreen(),
  );

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    return Scaffold(
      body: Row(
        children: [
          MyDrawer(),
          GetBuilder<DoctorsController>(
            init: DoctorsController(),
            initState: (state) {
              WidgetsBinding.instance.addPostFrameCallback((_){
                controller.GetData();
              });},
            builder: (controller) => Expanded(
              flex: 4,
              child: Column(
                children: [
                  MyAppbar(
                      text: "إضافة طبيب جديد",
                      backButton: IconButton(
                          onPressed: () async {
                            Get.back();
                            controller.clearAllFields();
                            await controller.doctors();
                          },
                          icon: Icon(
                            Icons.arrow_forward,
                            size: 5.vmin,
                            color: Colors.white,
                          ))),
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.all(2.vmin),
                      padding: EdgeInsets.all(2.vmin),
                      decoration: BoxDecoration(
                        color: ConstColors.grey,
                        borderRadius: BorderRadius.all(Radius.circular(3.vmin)),
                        border: Border.all(width: .2.vmin, color: ConstColors.darkBlue),
                      ),
                      child: SingleChildScrollView(
                        child: Form(
                          key: formKey,
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 10.vmin,
                                backgroundColor: ConstColors.darkBlue,
                                child: Stack(
                                  children: [
                                    controller.imageBytes == null
                                        ? Icon(
                                      Icons.person,
                                      size: 15.vmin,
                                      color: Colors.white,
                                    )
                                        : ClipOval(
                                      child: Image.memory(
                                        controller.imageBytes!,
                                        width: 20.vmin,
                                        height: 20.vmin,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: CircleAvatar(
                                        backgroundColor: Colors.white,
                                        child: IconButton(
                                          onPressed: () {
                                            controller.pickImage();
                                          },
                                          icon: Icon(
                                            Icons.camera_alt,
                                            color: ConstColors.darkBlue,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 3.vmin),
                              Padding(
                                padding: EdgeInsets.all(2.vmin),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        children: [
                                          PatientTextField(
                                            label: "الاسم الأول",
                                            controller: controller.firstNameCont,
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";
                                              }
                                              return null;
                                            },
                                          ),
                                          PatientTextField(
                                            label: "اسم الأب",
                                            controller: controller.fatherNameCont,
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";
                                              }
                                              return null;
                                            },
                                          ),
                                          PatientTextField(
                                            label: "الكنية",
                                            controller: controller.lastNameCont,
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";
                                              }
                                              return null;
                                            },
                                          ),
                                          MyDropdown(
                                            list: ["ذكر", "أنثى"],
                                            label: "الجنس",
                                            onChanged: (val) {
                                              controller.genderCont.text = val!;
                                            },
                                          ),
                                          PatientTextField(
                                            label: "تاريخ الميلاد",
                                            controller: controller.birthDateCont,
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";
                                              }
                                              return null;
                                            },
                                          ),
                                          PatientTextField(
                                            label: "الرقم الوطني",
                                            controller: controller.nationalNumberCont,
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";
                                              }
                                              return null;
                                            },
                                          ),
                                          PatientTextField(
                                            label: "العنوان",
                                            controller: controller.addressCont,
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";
                                              }
                                              return null;
                                            },
                                          ),
                                          PatientTextField(
                                            label: "رقم الموبايل",
                                            controller: controller.phoneCont,
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";
                                              }
                                              return null;
                                            },
                                          ),
                                          AppDropdown(
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";}},
                                            label: "الاختصاص",
                                            items: controller.specialityItems,
                                            value: controller.selectedSpecialityId,
                                            onChanged: (value) {
                                              controller.selectedSpecialityId = value;
                                              controller.update();
                                            },
                                            hint: '',
                                          ),
                                          PatientTextField(
                                            label: "البريد الإلكتروني",
                                            controller: controller.emailCont,
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";
                                              }
                                              if (!val.isEmail) {
                                                return "النص غير صالح !";
                                              }
                                              return null;
                                            },
                                          ),
                                          PatientTextField(
                                            label: "كلمة المرور",
                                            controller: controller.passwordCont,
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";
                                              }
                                              if (val.length < 6) {
                                                return "يجب أن تكون كلمة المرور 6 أحرف على الأقل";
                                              }
                                              return null;
                                            },
                                          ),
                                          PatientTextField(
                                            label: "تأكيد كلمة المرور",
                                            controller: controller.confirmPasswordCont,
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";
                                              }
                                              if (val != controller.passwordCont.text) {
                                                return "كلمة المرور غير متطابقة";
                                              }
                                              return null;
                                            },
                                          ),
                                          PatientTextField(
                                            label: "رقم الرخصة",
                                            controller: controller.licenseNumberCont,
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";
                                              }
                                              return null;
                                            },
                                          ),
                                          PatientTextField(
                                            label: "سنوات الخبرة",
                                            controller: controller.experienceYearsCont,
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";
                                              }
                                              if (int.tryParse(val) == null) {
                                                return "يرجى إدخال رقم صحيح";
                                              }
                                              return null;
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 5.vmin,
                                      height: 215.vmin,
                                      child: VerticalDivider(width: 2.vmin, color: Colors.black),
                                    ),
                                    Expanded(
                                      child: Column(
                                        children: [
                                          PatientTextField(
                                            label: "تكلفة الموعد",
                                            controller: controller.meetCostCont,
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";
                                              }
                                              if (double.tryParse(val) == null) {
                                                return "يرجى إدخال رقم صالح";
                                              }
                                              return null;
                                            },
                                          ),
                                          PatientTextField(
                                            label: "نبذة",
                                            controller: controller.bioCont,
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";
                                              }
                                              return null;
                                            },
                                          ),
                                          PatientTextField(
                                            label: "عدد المناوبات",
                                            controller: controller.shiftsCountCont,
                                            onChanged: (val) {
                                              controller.updateShiftsList();
                                            },
                                            validator: (val) {
                                              if (val == null || val.isEmpty) {
                                                return "هذا الحقل مطلوب !";
                                              }
                                              if (int.tryParse(val) == null) {
                                                return "يرجى إدخال رقم صحيح";
                                              }
                                              return null;
                                            },
                                          ),
                                          Obx(() => ListView.builder(
                                            shrinkWrap: true,
                                            physics: NeverScrollableScrollPhysics(),
                                            itemCount: controller.shifts.length ?? 0,
                                            itemBuilder: (context, index) {
                                              final shift = controller.shifts[index];
                                              return Padding(
                                                padding: EdgeInsets.symmetric(vertical: 1.vmin),
                                                child: Container(
                                                  padding: EdgeInsets.all(2.vmin),
                                                  decoration: BoxDecoration(
                                                    color: ConstColors.grey,
                                                    borderRadius: BorderRadius.circular(2.vmin),
                                                    border: Border.all(color: ConstColors.darkBlue),
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      MyDropdown(
                                                        validator: (val) {
                                                          if (val == null || val.isEmpty) {
                                                            return "هذا الحقل مطلوب !";}},
                                                        label: "اليوم",
                                                        list: controller.daysOfWeek
                                                            .map((e) => e['name'] as String)
                                                            .toList(),
                                                        onChanged: (val) {
                                                          final day = controller.daysOfWeek.firstWhere(
                                                                  (e) => e['name'] == val);
                                                          shift.dayId = day['id'] as int;
                                                        },
                                                      ),
                                                      PatientTextField(
                                                        validator: (val) {
                                                          if (val == null || val.isEmpty) {
                                                            return "هذا الحقل مطلوب !";}},
                                                        label: "من",
                                                        controller: TextEditingController(text: shift.from ?? ''),
                                                        onChanged: (val) {
                                                          shift.from = val;
                                                        },
                                                      ),
                                                      PatientTextField(
                                                        validator: (val) {
                                                          if (val == null || val.isEmpty) {
                                                            return "هذا الحقل مطلوب !";}},
                                                        label: "إلى",
                                                        controller: TextEditingController(text: shift.to ?? ''),
                                                        onChanged: (val) => shift.to = val,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            },
                                          )),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 3.vmin),
                              controller.isloading
                                  ? CircularProgressIndicator(color: ConstColors.darkBlue)
                                  : AppButton(
                                text: "حفظ",
                                onTap: () async {
                                  if (formKey.currentState!.validate()) {
                                    await controller.storeDoctor();
                                  }
                                },
                                width: 20.vmin,
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
