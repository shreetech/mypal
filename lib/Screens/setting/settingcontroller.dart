import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:mypal/Screens/home/homecontroller.dart';
import 'package:mypal/Screens/setting/autoupadatemodel.dart';
import 'package:mypal/constents/themeservice.dart';
import 'package:mypal/networkhendler/network_hendler.dart';
import 'package:mypal/widget/deletedialog.dart';

class SettingController extends GetxController {
  RxBool autoaccept = false.obs;
  RxBool searchfriend = false.obs;
  RxBool isdark = false.obs;
  RxBool automsg = false.obs;

  var homecontroller = Get.find<HomeController>();

  deletemyaccount() async {
    Get.dialog(const Dialog(
      child: deletedialog(),
    ));
  }

  autoacceptsetting() async {
    AutoupdatetModel autoupdatetModel = AutoupdatetModel(
        u_id: homecontroller.loginuser.value.id.toString(),
        status: autoaccept.value ? '0' : '1');
    var result = await NetworkHandler.post(
        autoupdatetModel.tomap(), 'allow_auto_accept');
    if (result['success']) {
      homecontroller.getuserdetails();
      autoaccept.value = !autoaccept.value;
    } else {
      Fluttertoast.showToast(
          msg: 'An error occurred please try again later',
          fontSize: 16,
          gravity: ToastGravity.CENTER);
    }
  }

  frdssearchsetting() async {
    AutoupdatetModel autoupdatetModel = AutoupdatetModel(
        u_id: homecontroller.loginuser.value.id.toString(),
        status: searchfriend.value ? '0' : '1');
    var result = await NetworkHandler.post(
        autoupdatetModel.tomap(), 'allow_frds_search');
    if (result['success']) {
      homecontroller.getuserdetails();
      searchfriend.value = !searchfriend.value;
    } else {
      Fluttertoast.showToast(
          msg: 'An error occurred please try again later',
          fontSize: 16,
          gravity: ToastGravity.CENTER);
    }
  }

  @override
  void onInit() {
    autoaccept.value =
        homecontroller.loginuser.value.allowAutoAccept == '0' ? false : true;
    searchfriend.value =
        homecontroller.loginuser.value.allowFriendsSearch == '0' ? false : true;
    isdark.value = ThemeService().isSavedDarkmode();
    super.onInit();
  }
}
