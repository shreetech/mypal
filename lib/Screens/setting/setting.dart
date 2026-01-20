import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/avatarupdate/avatarupdate.dart';
import 'package:mypal/Screens/setting/settingcontroller.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/constents/googlead.dart';
import 'package:mypal/constents/themeservice.dart';
import 'package:mypal/routers/app_routers.dart';
import 'package:mypal/widget/textbtn.dart';
import 'package:mypal/widget/textswitch.dart';

// ignore: must_be_immutable
class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  var setttingcontroller = Get.put(SettingController());
  var adcontroller = Get.find<GoogleADController>();

  @override
  void initState() {
    adcontroller.initBannerAd();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Text(
            "Settings",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w500,
              fontSize: 20,
              color: primarycolor,
            ),
          ),
        ),
        actions: [
          InkWell(
            onTap: () {
              Get.back();
            },
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Center(
                child: Icon(
                  Icons.close,
                  color: primarycolor,
                  size: 35,
                ),
              ),
            ),
          ),
          const SizedBox(
            width: 20,
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Obx(
          () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 30,
              ),
              textswitch(
                name: 'Dark Mode',
                widget: FlutterSwitch(
                  value: setttingcontroller.isdark.value,
                  width: 50.0,
                  height: 25.0,
                  toggleSize: 20.0,
                  onToggle: (val) {
                    ThemeService().changeThemeMode();
                    setttingcontroller.isdark.value = val;
                  },
                  activeColor: primarycolor,
                  inactiveColor: Colors.grey,
                ),
              ),
              textbtn(
                name: 'Avatar',
                ontab: () {
                  Get.dialog(
                      barrierDismissible: false,
                      Dialog(
                        child: AvatarUpadte(),
                      ));
                },
              ),
              textswitch(
                name: 'Allow Auto Accept',
                widget: FlutterSwitch(
                  value: setttingcontroller.autoaccept.value,
                  width: 50.0,
                  height: 25.0,
                  toggleSize: 20.0,
                  onToggle: (val) {
                    if (adcontroller.inPlan.value) {
                      setttingcontroller.autoacceptsetting();
                    } else {
                      Fluttertoast.showToast(
                          msg: 'This premium feature please subscribe ',
                          fontSize: 16,
                          gravity: ToastGravity.CENTER);
                    }
                  },
                  activeColor: primarycolor,
                  inactiveColor: Colors.grey,
                ),
              ),
              textswitch(
                name: 'Allow Friend Search',
                widget: FlutterSwitch(
                  value: setttingcontroller.searchfriend.value,
                  width: 50.0,
                  height: 25.0,
                  toggleSize: 20.0,
                  onToggle: (val) {
                    if (adcontroller.inPlan.value) {
                      setttingcontroller.frdssearchsetting();
                    } else {
                      Fluttertoast.showToast(
                          msg: 'This premium feature please subscribe ',
                          fontSize: 16,
                          gravity: ToastGravity.CENTER);
                    }
                  },
                  activeColor: primarycolor,
                  inactiveColor: Colors.grey,
                ),
              ),
              textbtn(
                name: 'Premium Subscription Information',
                ontab: () {
                  Get.toNamed(AppRoutet.subscription);
                },
              ),
              setttingcontroller.homecontroller.adcontroller.isAdloaded.value
                  ? setttingcontroller.homecontroller.adcontroller
                      .bannerAdWidget()
                  : Container(),
              textswitch(
                name: 'Auto Greeting Message',
                widget: FlutterSwitch(
                  value: setttingcontroller.automsg.value,
                  width: 50.0,
                  height: 25.0,
                  toggleSize: 20.0,
                  onToggle: (val) {
                    if (adcontroller.inPlan.value) {
                      setttingcontroller.automsg.value = val;
                    } else {
                      Fluttertoast.showToast(
                          msg: 'This premium feature please subscribe ',
                          fontSize: 16,
                          gravity: ToastGravity.CENTER);
                    }
                  },
                  activeColor: primarycolor,
                  inactiveColor: Colors.grey,
                ),
              ),
              textbtn(
                name: 'Blocked Friends',
                ontab: () {
                  Get.toNamed(AppRoutet.blocked);
                },
              ),
              textbtn(
                name: 'Delete Account',
                ontab: () {
                  setttingcontroller.deletemyaccount();
                },
              ),
              textbtn(
                name: 'Terms of Service',
                ontab: () {
                  Get.toNamed(AppRoutet.webview,
                      arguments: 'terms_and_conditions');
                },
              ),
              textbtn(
                name: 'Privacy Policy',
                ontab: () {
                  Get.toNamed(AppRoutet.webview, arguments: 'privacy_policy');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
