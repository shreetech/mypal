import 'package:get/get.dart';
import 'package:mypal/Screens/home/homecontroller.dart';
import 'package:mypal/Screens/blockedusers/blockedusermodel.dart';
import 'package:mypal/networkhendler/network_hendler.dart';

class BlcokedUserController extends GetxController {
  var homecontroller = Get.find<HomeController>();
  RxList<BlockeduserList> blocklist = <BlockeduserList>[].obs;
  RxBool isloading = false.obs;

  getmyblocklist() async {
    isloading(true);
    var result = await NetworkHandler.get(
        'get_my_blocked_frds/${homecontroller.loginuser.value.id}');
    if (result['success']) {
      BlockeduserModel blockeduserModel = BlockeduserModel.fromJson(result);
      blocklist.value = blockeduserModel.data ?? [];
      isloading(false);
    }
  }

  @override
  void onInit() {
    getmyblocklist();
    super.onInit();
  }
}
