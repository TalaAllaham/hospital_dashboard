import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/const/colors.dart';

class CaseContainer extends StatelessWidget {
  const CaseContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
      margin: EdgeInsets.symmetric(horizontal: 2.vmin,vertical: 3.vmin),
       width: 5.vmin,
       height: 5.vmin,
      decoration: BoxDecoration(
        color: ConstColors.grey,
        borderRadius: BorderRadius.all(Radius.circular(3.vmin)),
        border: Border.all(width: .2.vmin,color: ConstColors.darkBlue),
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            ListTile(
              title: Text("محمد ياسر البقاعي"),
              leading: CircleAvatar(child: Icon(Icons.person,color: Colors.white,size: 4.5.vmin),
              backgroundColor: ConstColors.darkBlue,),
              subtitle: Text("سرطان أوعية"),
            ),
            Divider(
              indent: 2.vmin,
              endIndent: 2.vmin,
              color: Colors.black,),
            ListTile(
                title: Text("الحالة المرضية"),
                subtitle: Text("عملبة استئصال عقد لمفاوية ")),
            ListTile(
                title: Text("درجة الخطورة"),
                subtitle: Text("10")),
            ListTile(
                title: Text("المبلغ المطلوب"),
                subtitle: Text("1000\ل.س")),
            ListTile(
                title: Text("المبلغ المجمع"),
                subtitle: Text("0\ل.س")),
            ListTile(
                title: Text("الوقت النهائي"),
                subtitle: Text("27/10/2025")),
            SizedBox(
              height: 2.vmin,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: (){},
                  child: Text("قبول",style: TextStyle(
                    color: Colors.green,
                    fontSize: 5.spa,
                    fontWeight: FontWeight.bold
                  ),)),
                ElevatedButton(
                  onPressed: (){},
                  child: Text("رفض",style: TextStyle(
                  fontSize: 5.spa,
                  color: Colors.red,
                  fontWeight: FontWeight.bold
                  ))),
            ])
          ],
        ),
      ),
    );
  }
}
