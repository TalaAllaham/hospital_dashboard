import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/core_component/my_popup.dart';

class ConsultationContainer extends StatelessWidget {
  const ConsultationContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 2.vmin, vertical: 3.vmin),
      padding: EdgeInsets.all(1.vmin),
      decoration: BoxDecoration(
        color: ConstColors.grey,
        borderRadius: BorderRadius.all(Radius.circular(3.vmin)),
        border: Border.all(width: .2.vmin, color: ConstColors.darkBlue),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text("محمد ياسر البقاعي",style:
                TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12.sp
                ),),
              leading: CircleAvatar(
                child: Icon(Icons.person, color: Colors.white, size: 4.5.vmin),
                backgroundColor: ConstColors.darkBlue,
              ),
              subtitle: Text("عينية",style: TextStyle(fontSize: 6.spa),),
              trailing: CircleAvatar(
                radius: 3.vmin,
                backgroundColor: Colors.grey.shade400,
                child: IconButton(
                  onPressed: () => myPopup(message: "هل أنت متأكد من حذف الاستشارة ؟", onTap: () {  }),
                  icon: Icon(
                    Icons.delete,
                    color: ConstColors.red,
                    size: 4.vmin,
                  ),
                ),
              ),
            ),
            Divider(
              indent: 2.vmin,
              endIndent: 2.vmin,
              color: Colors.black,
            ),
            ListTile(
              title: Text("الاستشارة :",
                style:
                TextStyle(
                fontSize: 6.spa,
                  fontWeight: FontWeight.bold
              ),),
              subtitle: Text("هل عملية المياه البيضاء تؤثر على الرؤية مع تقدم العمرهل عملية المياه البيضاء تؤثر على الرؤية مع تقدم العمرهل عملية المياه البيضاء تؤثر على الرؤية مع تقدم العمرهل عملية المياه البيضاء تؤثر على الرؤية مع تقدم العمرهل عملية المياه البيضاء تؤثر على الرؤية مع تقدم العمرهل عملية المياه البيضاء تؤثر على الرؤية مع تقدم العمرهل عملية المياه البيضاء تؤثر على الرؤية مع تقدم العمرهل عملية المياه البيضاء تؤثر على الرؤية مع تقدم العمرهل عملية المياه البيضاء تؤثر على الرؤية مع تقدم العمرهل عملية المياه البيضاء تؤثر على الرؤية مع تقدم العمرهل عملية المياه البيضاء تؤثر على الرؤية مع تقدم العمرهل عملية المياه البيضاء تؤثر على الرؤية مع تقدم العمرهل عملية المياه البيضاء تؤثر على الرؤية مع تقدم العمرهل عملية المياه البيضاء تؤثر على الرؤية مع تقدم العمرهل عملية المياه البيضاء تؤثر على الرؤية مع تقدم العمرهل عملية المياه البيضاء تؤثر على الرؤية مع تقدم العمرهل عملية المياه البيضاء تؤثر على الرؤية مع تقدم العمرهل عملية المياه البيضاء تؤثر على الرؤية مع تقدم الع عملية المياه",
                style:
                TextStyle(
                  fontSize: 6.spa
                ),),
            ),
          ],
        ),
      ),
    );
  }
}