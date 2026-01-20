import 'package:appinio_swiper/appinio_swiper.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:mypal/Screens/home/homecontroller.dart';
import 'package:mypal/Screens/matching/matchingmodel.dart';
import 'package:mypal/networkhendler/network_hendler.dart';
import 'package:mypal/routers/app_routers.dart';

class MatchingController extends GetxController {
  RxInt insert = 2.obs;
  final AppinioSwiperController cardcontroller = AppinioSwiperController();
  RxInt listint = 0.obs;
  var homecontroller = Get.find<HomeController>();

  RxList<Matchingdata> matchinglist = <Matchingdata>[].obs;

  getmymatching() async {
    var result = await NetworkHandler.get(
        'get_matching_partner/${homecontroller.loginuser.value.id}');
    if (result['success']) {
      MatchingModel matchingModel = MatchingModel.fromJson(result);
      matchinglist.value = matchingModel.data ?? [];
    }
  }

  friendrequest(String fid) async {
    var result = await NetworkHandler.post({"sds": "sds"},
        'friend_request/${homecontroller.loginuser.value.id}/$fid');
    if (result['success']) {
      Fluttertoast.showToast(
          msg: 'friend request sent successfully',
          fontSize: 16,
          gravity: ToastGravity.CENTER);
    } else {
      Fluttertoast.showToast(
          msg: result['message'], fontSize: 16, gravity: ToastGravity.CENTER);
    }
  }

  onbackpress(BuildContext context) async {
    Get.toNamed(AppRoutet.homescreen);
    return false;
  }

  @override
  void onInit() {
    getmymatching();
    super.onInit();
  }
}
