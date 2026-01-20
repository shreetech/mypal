import 'dart:async';

import 'package:get/get.dart';
import 'package:mypal/Screens/home/homecontroller.dart';
import 'package:mypal/model/reqmodel.dart';
import 'package:mypal/Screens/reqtostranger/reqtorespons.dart';
import 'package:mypal/model/usermodel.dart';
import 'package:mypal/networkhendler/network_hendler.dart';

class ReqtoController extends GetxController {
  RxList<Reqdata> reqtolist = <Reqdata>[].obs;
  var homecontroller = Get.find<HomeController>();
  Timer? timer;

  getreqto() async {
    reqtolist.clear();
    var result = await NetworkHandler.post({"sds": "Sds"},
        'requesttostranger/${homecontroller.loginuser.value.id}');
    if (result['success']) {
      ReqModel reqtoModel = ReqModel.fromJson(result);
      reqtolist.value = reqtoModel.data ?? [];
    }
  }

  requeststatuscheck(String fId, Data fdata) async {
    var result = await NetworkHandler.get(
        'request_status_check/${homecontroller.loginuser.value.id}/$fId');
    if (result['success']) {
      if (result['data'] == 'Request Not Accepted') {
        Get.to(ResponstoReq(
          name: fdata.username ?? "",
          pic: fdata.profile ?? "",
        ));
      } else {}
    }
  }

  @override
  void onInit() {
    getreqto();
    Timer.periodic(const Duration(seconds: 5), (timer) {
      getreqto();
    });
    super.onInit();
  }
}
