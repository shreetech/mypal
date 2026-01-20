import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mypal/Screens/splash/splashcontroller.dart';
import 'package:mypal/constents/images.dart';

// ignore: must_be_immutable
class Splash extends StatelessWidget {
  Splash({super.key});
  var splashcontroller = Get.put(SplashController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          Theme.of(context).brightness == Brightness.dark
              ? splashimgdark
              : splashimg,
          width: MediaQuery.of(context).size.width / 3,
        ),
      ),
    );
  }
}
