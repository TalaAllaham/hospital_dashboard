import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_project/modules/donors_cases/presentation/components/pop_ups.dart';
import '../../../../core/const/colors.dart';

class DonorCaseContainer extends StatefulWidget {
  const DonorCaseContainer({super.key});

  @override
  State<DonorCaseContainer> createState() => _DonorContainerState();
}

class _DonorContainerState extends State<DonorCaseContainer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 2.vmin, vertical: 3.vmin),
      decoration: BoxDecoration(
        color: ConstColors.grey,
        borderRadius: BorderRadius.all(Radius.circular(3.vmin)),
        border: Border.all(width: .2.vmin, color: ConstColors.darkBlue),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            ListTile(
              title: Text(
                "محمد الأحمد",
                style: TextStyle(fontSize: 5.spa),
              ),
              leading: CircleAvatar(
                radius: 2.5.vmin,
                child: Icon(Icons.person, color: Colors.white, size: 3.8.vmin),
                backgroundColor: ConstColors.darkBlue,
              ),
              subtitle: Text(
                "تبرع للحالة رقم 1080152",
                style: TextStyle(fontSize: 4.spa),
              ),
            ),
            ListTile(
              title: Text(
                "ahmad@gmail.com",
                style: TextStyle(fontSize: 5.spa),
              ),
              leading: CircleAvatar(
                radius: 2.5.vmin,
                child: Icon(
                    Icons.email_outlined, color: Colors.white, size: 3.8.vmin),
                backgroundColor: ConstColors.darkBlue,
              ),
            ),
            ListTile(
              title: Text(
                "11115555554",
                style: TextStyle(fontSize: 5.spa),
              ),
              leading: CircleAvatar(
                radius: 2.5.vmin,
                child: Icon(Icons.person_pin_rounded, color: Colors.white,
                    size: 3.8.vmin),
                backgroundColor: ConstColors.darkBlue,
              ),
            ),
            ListTile(
              title: Text(
                "دمشق",
                style: TextStyle(fontSize: 5.spa),
              ),
              leading: CircleAvatar(
                radius: 2.5.vmin,
                child: Icon(Icons.my_location_outlined, color: Colors.white,
                    size: 3.8.vmin),
                backgroundColor: ConstColors.darkBlue,
              ),
            ),
            ListTile(
              title: Text(
                "ركن الدين ، ساحة شمدين , بناء الرفاعي",
                style: TextStyle(fontSize: 5.spa),
              ),
              leading: CircleAvatar(
                radius: 2.5.vmin,
                child: Icon(Icons.location_on_outlined, color: Colors.white,
                    size: 3.8.vmin),
                backgroundColor: ConstColors.darkBlue,
              ),
            ),
            ListTile(
              title: Text(
                "09888544",
                style: TextStyle(fontSize: 5.spa),
              ),
              leading: CircleAvatar(
                radius: 2.5.vmin,
                child: Icon(
                    Icons.phone_outlined, color: Colors.white, size: 3.8.vmin),
                backgroundColor: ConstColors.darkBlue,
              ),
            ),
            ListTile(
              title: Text(
                "10/2/2025",
                style: TextStyle(fontSize: 5.spa),
              ),
              leading: CircleAvatar(
                radius: 2.5.vmin,
                child: Icon(Icons.date_range_outlined, color: Colors.white,
                    size: 3.8.vmin),
                backgroundColor: ConstColors.darkBlue,
              ),
            ),
            // ListTile(
            //   onTap: () =>
            //       SpecialtyPopup.specialityDialog(
            //           message: "أدخل المبلغ المدفوع :",
            //           onAdd: _addAmount,
            //           context: context,
            //           error: " الرجاء إدخال المبلغ",
            //           height: 33.vmin,
            //           width: 50.vmin,
            //           nextField: false
            //       ),
            //   title: Text(
            //     _amount,
            //     style: TextStyle(fontSize: 5.spa),
            //   ),
            //   leading: CircleAvatar(
            //     radius: 2.5.vmin,
            //     child: Icon(Icons.monetization_on_outlined, color: Colors.white,
            //         size: 3.8.vmin),
            //     backgroundColor: ConstColors.darkBlue,
            //   ),
            //   trailing: Icon(
            //     Icons.edit,
            //     color: ConstColors.darkBlue,
            //     size: 3.8.vmin,
            //   ),
            // ),
            ListTile(
              onTap: () => donorCasePopup(),
              title: Text(
                "وصل التبرع",
                style: TextStyle(fontSize: 5.spa),
              ),
              trailing: Icon(
                Icons.ads_click_outlined,
                color: ConstColors.darkBlue,
                size: 3.8.vmin,
              ),
              leading: CircleAvatar(
                radius: 2.5.vmin,
                child: Icon(
                    Icons.image_outlined, color: Colors.white, size: 3.8.vmin),
                backgroundColor: ConstColors.darkBlue,
              ),
            ),
            SizedBox(height: 2.vmin),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    child: Text(
                      "قبول",
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 5.spa,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 8.vmin,),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text(
                      "رفض",
                      style: TextStyle(
                        fontSize: 5.spa,
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  String _amount = "1500ل.س";

  void _addAmount(String value1,String value2) async {
    //await StorageHelper().setAmount(value1, key: 'val');
    setState(() {
      _amount = "$value1\ل.س";
    });
  }

  @override
  void initState() {
    super.initState();
  //  _loadAmount();
  }

  // void _loadAmount() async {
  //   String? savedAmount = await StorageHelper().getAmount(key: 'val');
  //   if (savedAmount != null) {
  //     setState(() {
  //       _amount = "$savedAmount\$";
  //     });
  //   }
   }
//TODO :: Controller for money


