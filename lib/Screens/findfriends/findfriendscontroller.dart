import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:mypal/Screens/findfriends/searchmodel.dart';
import 'package:mypal/Screens/home/homecontroller.dart';

import 'package:mypal/networkhendler/network_hendler.dart';
import 'package:mypal/routers/app_routers.dart';

class FindFriendController extends GetxController {
  TextEditingController searchcontroller = TextEditingController();
  RxList<Searchdata> searchlist = <Searchdata>[].obs;
  var homecontroller = Get.find<HomeController>();

  seaechfriend() async {
    if (searchcontroller.text.trim().isEmpty) {
      searchlist.clear();
    } else {
      var result = await NetworkHandler.get(
          'search_friend/${searchcontroller.text.trim()}');
      if (result['success']) {
        SearchModel searchModel = SearchModel.fromJson(result);
        searchlist.value = searchModel.data ?? [];
      }
    }
  }

  friendrequest(String fid) async {
    var result = await NetworkHandler.post({"sds": "sds"},
        'friend_request/${homecontroller.loginuser.value.id}/$fid');
    if (result['success']) {
      Get.back();
      Fluttertoast.showToast(
          msg: 'friend request sent successfully',
          fontSize: 16,
          gravity: ToastGravity.CENTER);
    } else {
      Get.back();
      Fluttertoast.showToast(
          msg: result['message'], fontSize: 16, gravity: ToastGravity.CENTER);
    }
  }

  onbackpress(BuildContext context) async {
    Get.toNamed(AppRoutet.homescreen);
    return false;
  }
}
