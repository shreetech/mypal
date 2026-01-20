import 'dart:math';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/constents/googlead.dart';
import 'package:mypal/constents/images.dart';
import 'package:mypal/constents/needfuncations.dart';
import 'package:mypal/constents/themeservice.dart';
import 'package:mypal/model/usermodel.dart';
import 'package:mypal/networkhendler/network_hendler.dart';
import 'package:mypal/routers/app_routers.dart';
import 'package:mypal/widget/buttomsheet.dart';

class HomeController extends GetxController {
  Rx<Data> loginuser = Data().obs;
  Rx<Data> chatuser = Data().obs;
  RxBool showdialog = false.obs;
  RxBool isdark = false.obs;
  RxBool issearch = false.obs;
  RxString imageloader = ''.obs;
  final random = Random();
  var adcontroller = Get.find<GoogleADController>();

  getuserdetails() async {
    String ip = await Needfuncations.getphoneinfo();
    var reslut = await NetworkHandler.get('getMyDetail/$ip');
    if (reslut['success']) {
      UserModel userModel = UserModel.fromJson(reslut);
      loginuser.value = userModel.data!;
      adcontroller.getativeplan(loginuser.value.id.toString());
    }
  }

  getrandomusers() async {
    if (issearch.value) {
      var reslut = await NetworkHandler.get(
          'get_random_users/${loginuser.value.id}/stop');
      if (reslut['success']) {
        issearch(false);
      }
    } else {
      imageloader.value = findfriend[random.nextInt(findfriend.length)];
      issearch(true);
      var reslut = await NetworkHandler.get(
          'get_random_users/${loginuser.value.id}/start');

      if (reslut['success']) {
        issearch(false);
        UserModel userModel = UserModel.fromJson(reslut);
        chatuser.value = userModel.data!;
        Get.toNamed(AppRoutet.chatscreen,
            arguments: {'m_type': 'r', 'chatuser': chatuser});
      }
    }
  }

  warningdialog() async {
    isdark.value = ThemeService().isSavedDarkmode();
    await Future.delayed(
      Duration.zero,
      () => Get.dialog(
        Dialog(
          child: WillPopScope(
            onWillPop: () async => false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Text(
                    "Please be careful!",
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                        color: Colors.red),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Text(
                    '  * This app can make new friends. But the vulgar expression to the dialogue, hate speech, may contain gore, sexual behavior, etc. ',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w400,
                      fontSize: 15,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Text(
                    "  * Do not expose your personal information especially phone numbers exchanged. ",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w400,
                      fontSize: 15,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Text(
                    "  * It is also strictly forbidden of offend users.",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w400,
                      fontSize: 15,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  width: Get.width,
                  padding: const EdgeInsets.only(right: 20, left: 5),
                  child: RichText(
                    textAlign: TextAlign.justify,
                    text: TextSpan(
                        text: ' By continuing you agree to our ',
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                            color: isdark.value ? Colors.white : Colors.black),
                        children: [
                          TextSpan(
                            text: 'terms of service ',
                            recognizer: TapGestureRecognizer()
                              ..onTap = () => Get.toNamed(AppRoutet.webview,
                                  arguments: 'terms_and_conditions'),
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                decoration: TextDecoration.underline,
                                fontSize: 12,
                                color: primarycolor),
                          ),
                          TextSpan(
                            text: 'and ',
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color:
                                    isdark.value ? Colors.white : Colors.black),
                          ),
                          TextSpan(
                            text: 'privacy policy',
                            recognizer: TapGestureRecognizer()
                              ..onTap = () => Get.toNamed(AppRoutet.webview,
                                  arguments: 'privacy_policy'),
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                decoration: TextDecoration.underline,
                                fontSize: 12,
                                color: primarycolor),
                          ),
                        ]),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: Container(
                          height: 50,
                          width: double.infinity,
                          decoration: BoxDecoration(
                              color: primarycolor,
                              border: Border.all(color: colorgrey),
                              borderRadius: BorderRadius.circular(10)),
                          child: Center(
                            child: Text(
                              "CONFIRM",
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                  fontSize: 14),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  onbackpress(BuildContext context) async {
    Get.dialog(Dialog(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            height: 20,
          ),
          Image.asset(
            Theme.of(context).brightness == Brightness.dark
                ? appnamedark
                : appname,
            width: 80,
          ),
          const SizedBox(
            height: 15,
          ),
          Text(
            "Are you sure?",
            style:
                GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16),
          ),
          const SizedBox(
            height: 15,
          ),
          Text(
            "Do you want to exit an App",
            style:
                GoogleFonts.poppins(fontWeight: FontWeight.w400, fontSize: 14),
          ),
          const SizedBox(
            height: 15,
          ),
          Row(
            children: [
              Expanded(
                child: buttomsheettext(
                  bgcolor: primarycolor,
                  textcolor: Colors.white,
                  text: 'Yes',
                  ontab: () {
                    adcontroller.iniinterstitialad();
                    adcontroller.interstitialAd.show();
                  },
                ),
              ),
              Expanded(
                child: buttomsheettext(
                  bgcolor: Colors.black,
                  textcolor: Colors.white,
                  text: 'No',
                  ontab: () {
                    Get.back();
                  },
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
        ],
      ),
    ));
    return false;
  }

  @override
  void onInit() {
    getuserdetails();
    warningdialog();
    super.onInit();
  }
}
