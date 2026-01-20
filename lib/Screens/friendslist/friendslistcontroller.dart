import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mypal/routers/app_routers.dart';

class FriendslistController extends GetxController {
  onbackpress(BuildContext context) async {
    Get.toNamed(AppRoutet.homescreen);
    return false;
  }
}
