import 'dart:math';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:mypal/Screens/profileupdate/registermodel.dart';
import 'package:mypal/constents/needfuncations.dart';
import 'package:mypal/constents/string.dart';
import 'package:mypal/model/avtermodel.dart';
import 'package:mypal/networkhendler/network_hendler.dart';
import 'package:mypal/routers/app_routers.dart';

class ProfileController extends GetxController {
  TextEditingController namecontroller = TextEditingController();
  RxString country = 'Select country'.obs;
  RxString gender = ''.obs;
  RxString mypic = ''.obs;
  final random = Random();

  RxList<Avatardata> avatarlist = <Avatardata>[].obs;

  register() async {
    if (mypic.value == "") {
      Fluttertoast.showToast(
          msg: 'please select your profile image',
          fontSize: 16,
          gravity: ToastGravity.CENTER);
    } else if (country.value == 'Select country') {
      Fluttertoast.showToast(
          msg: 'please select your country',
          fontSize: 16,
          gravity: ToastGravity.CENTER);
    } else if (gender.value == '') {
      Fluttertoast.showToast(
          msg: 'please select your gender',
          fontSize: 16,
          gravity: ToastGravity.CENTER);
    } else {
      String ip = await Needfuncations.getphoneinfo();
      String? fcmkey = await Needfuncations().fcmToken();
      RegisterModel registerModel = RegisterModel(
          ip_address: ip,
          fcmtoken: '$fcmkey',
          country: country.value,
          username: namecontroller.text.trim(),
          gender: gender.value,
          mypic: mypic.value);
      var reslut = await NetworkHandler.post(registerModel.tomap(), 'register');
      if (reslut['success']) {
        Get.toNamed(AppRoutet.homescreen);
      }
    }
  }

  getallavataer() async {
    var reslut = await NetworkHandler.get('get_all_avatars');
    if (reslut['success']) {
      AvatarModel avatarModel = AvatarModel.fromJson(reslut);
      avatarlist.value = avatarModel.data ?? [];
    }
  }

  @override
  void onInit() {
    namecontroller.text = name[random.nextInt(name.length)];

    getallavataer();
    super.onInit();
  }
}
