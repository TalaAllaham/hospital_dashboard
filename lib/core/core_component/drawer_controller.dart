import 'package:get/get.dart';

class Drawer2Controller extends GetxController {
  var selectedItem = "".obs;

  void selectItem(String name) {
    selectedItem.value = name;
  }
}
