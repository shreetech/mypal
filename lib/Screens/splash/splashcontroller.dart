import 'dart:async';

import 'package:get/get.dart';
import 'package:mypal/constents/needfuncations.dart';
import 'package:mypal/routers/app_routers.dart';

class SplashController extends GetxController {
  sendhome() async {
    bool newuser = await Needfuncations.newusercheck();
    Timer(
        const Duration(seconds: 2),

        () => Get.toNamed(
              newuser ? AppRoutet.profile : AppRoutet.homescreen,
            ));
  }

  @override
  void onInit() {
    sendhome();
    super.onInit();
  }
}
