import 'package:get/get.dart';
import '../../../../core/core_component/my_snackbar.dart';
import '../../data/donor_model.dart';
import '../../data/donors_data_source.dart';

class DonorsController extends GetxController {

  Donor? donor;


  List<Donor>? data =[];

  bool isLoadingDonor = false;

  Future<void> donors() async {
    isLoadingDonor = true;
    update();
    data = await DonorsDataSource.getAllDonors();
    isLoadingDonor = false;
    update();
  }

  bool isLoadingDel = false;

  Future<void> deleteDonor(int id) async {
    isLoadingDel = true ;
    update();
    await DonorsDataSource.deleteDonor(id: id);
    isLoadingDel = false ;
    update();
    Get.back();
    MySnackBar.show(message: "تم حذف المتبرع بنجاح !");
    donors();
    update();
  }

  @override
  void onInit() {
    super.onInit();
  }
}
