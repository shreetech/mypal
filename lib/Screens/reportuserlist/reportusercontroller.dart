import 'package:get/get.dart';
import 'package:mypal/Screens/home/homecontroller.dart';
import 'package:mypal/Screens/reportuserlist/reportusermodel.dart';
import 'package:mypal/networkhendler/network_hendler.dart';

class ReportuserController extends GetxController {
  RxList<ReportList> reportlist = <ReportList>[].obs;
  var homecontroller = Get.find<HomeController>();
  getmyreport() async {
    var result = await NetworkHandler.get(
        'get_my_reported_frds/${homecontroller.loginuser.value.id}');
    if (result['success']) {
      ReportuserModel reportuserModel = ReportuserModel.fromJson(result);
      reportlist.value = reportuserModel.data ?? [];
    }
  }

  @override
  void onInit() {
    getmyreport();
    super.onInit();
  }
}
