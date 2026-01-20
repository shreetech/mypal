import 'package:get/get.dart';
import 'package:mypal/Screens/avatarupdate/avatarupdatemodel.dart';
import 'package:mypal/Screens/home/homecontroller.dart';
import 'package:mypal/constents/needfuncations.dart';
import 'package:mypal/model/avtermodel.dart';
import 'package:mypal/networkhendler/network_hendler.dart';

class AvatarupdateController extends GetxController {
  RxList<Avatardata> avatarlist = <Avatardata>[].obs;
  var homecontroller = Get.find<HomeController>();

  getallavataer() async {
    var reslut = await NetworkHandler.get('get_all_avatars');
    if (reslut['success']) {
      AvatarModel avatarModel = AvatarModel.fromJson(reslut);
      avatarlist.value = avatarModel.data ?? [];
    }
  }

  avatarupdate(String pic) async {
    String ip = await Needfuncations.getphoneinfo();
    AvatarupdateModel avatarupdateModel =
        AvatarupdateModel(ip_address: ip, mypic: pic);
    var result =
        await NetworkHandler.post(avatarupdateModel.tomap(), 'avatar_update');
    if (result['success']) {
      homecontroller.getuserdetails();
      Get.delete<AvatarupdateController>();
      Get.back();
    }
  }

  @override
  void onInit() {
    getallavataer();
    super.onInit();
  }
}
