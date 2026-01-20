import 'dart:async';

import 'package:get/get.dart';
import 'package:mypal/Screens/home/homecontroller.dart';
import 'package:mypal/model/reqmodel.dart';
import 'package:mypal/networkhendler/network_hendler.dart';

class ChatlistController extends GetxController {
  RxList<Reqdata> chatlist = <Reqdata>[].obs;
  var homecontroller = Get.find<HomeController>();
  getchatlist() async {
    chatlist.clear();
    var result = await NetworkHandler.post(
        {'sd': 'sd'}, 'getMyChatList/${homecontroller.loginuser.value.id}');
    if (result['success']) {
      ReqModel reqModel = ReqModel.fromJson(result);
      chatlist.value = reqModel.data ?? [];
    }
  }

  @override
  void onInit() {
    getchatlist();
    Timer.periodic(const Duration(seconds: 5), (timer) {
      getchatlist();
    });
    super.onInit();
  }
}
