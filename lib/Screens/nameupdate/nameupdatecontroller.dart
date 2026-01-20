import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:mypal/Screens/home/homecontroller.dart';
import 'package:mypal/Screens/nameupdate/nameupdatemodel.dart';
import 'package:mypal/constents/needfuncations.dart';
import 'package:mypal/networkhendler/network_hendler.dart';

class NameupdateController extends GetxController {
  TextEditingController namecontroller = TextEditingController();
  var homecontroller = Get.find<HomeController>();

  usernameupdate() async {
    if (homecontroller.loginuser.value.username == namecontroller.text) {
      Fluttertoast.showToast(
          msg: 'please enter new name',
          fontSize: 16,
          gravity: ToastGravity.CENTER);
    } else if (namecontroller.text.trim().isEmpty ||
        namecontroller.text.trim().length < 4) {
      Fluttertoast.showToast(
          msg: "Name must be 4 characters",
          fontSize: 16,
          gravity: ToastGravity.CENTER);
    } else {
      String ip = await Needfuncations.getphoneinfo();
      NameupdateModel nameupdateModel =
          NameupdateModel(ip_address: ip, username: namecontroller.text.trim());
      var result = await NetworkHandler.post(
          nameupdateModel.tomap(), 'user_name_update');
      if (result['success']) {
        homecontroller.getuserdetails();
        Get.back();
      }
    }
  }

  @override
  void onInit() {
    namecontroller.text = homecontroller.loginuser.value.username ?? "";
    super.onInit();
  }
}
