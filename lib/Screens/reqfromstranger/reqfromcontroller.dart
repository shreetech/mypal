import 'dart:async';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:mypal/Screens/home/homecontroller.dart';
import 'package:mypal/Screens/reqfromstranger/reqfromrespons.dart';
import 'package:mypal/model/reqmodel.dart';
import 'package:mypal/model/usermodel.dart';
import 'package:mypal/networkhendler/network_hendler.dart';

class ReqfromController extends GetxController {
  RxList<Reqdata> reqfromlist = <Reqdata>[].obs;
  var homecontroller = Get.find<HomeController>();
  getreqfrom() async {
    reqfromlist.clear();
    var result = await NetworkHandler.post({"sds": "Sds"},
        'requestfromstranger/${homecontroller.loginuser.value.id}');
    if (result['success']) {
      ReqModel reqtoModel = ReqModel.fromJson(result);
      reqfromlist.value = reqtoModel.data ?? [];
    }
  }

  requeststatuscheck(String fId, Data fdata) async {
    var result = await NetworkHandler.get(
        'request_status_check/$fId/${homecontroller.loginuser.value.id}/');
    if (result['success']) {
      if (result['data'] == 'Request Not Accepted') {
        Get.dialog(
            barrierDismissible: false,
            Dialog(
              child: ResponsfromReq(
                name: fdata.username ?? "",
                pic: fdata.profile ?? "",
                id: fdata.id.toString(),
              ),
            ));
      } else {}
    }
  }

  requestaccept(String fId) async {
    var result = await NetworkHandler.post({'as': 'as'},
        'request_accept/${homecontroller.loginuser.value.id}/$fId/');
    if (result['success']) {
      Fluttertoast.showToast(
          msg: 'request accepted successfully. view on chat list',
          fontSize: 16,
          gravity: ToastGravity.CENTER);

      getreqfrom();
      Get.back();
    } else {
      Fluttertoast.showToast(
          msg: result['message'], fontSize: 16, gravity: ToastGravity.CENTER);
    }
  }

  requestdeny(String fId) async {
    var result = await NetworkHandler.post({'as': 'as'},
        'request_deny/${homecontroller.loginuser.value.id}/$fId/');
    if (result['success']) {
      Fluttertoast.showToast(
          msg: 'request remove successfully',
          fontSize: 16,
          gravity: ToastGravity.CENTER);

      getreqfrom();
      Get.back();
    }
  }

  @override
  void onInit() {
    getreqfrom();
    Timer.periodic(const Duration(seconds: 5), (timer) {
      getreqfrom();
    });
    super.onInit();
  }
}
