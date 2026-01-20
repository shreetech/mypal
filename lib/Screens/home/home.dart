import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/home/homecontroller.dart';
import 'package:mypal/constents/images.dart';
import 'package:mypal/widget/menubtn.dart';
import 'package:mypal/widget/navbar.dart';

// ignore: must_be_immutable
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  var homecontroller = Get.put(HomeController(), permanent: true);

  @override
  void initState() {
    homecontroller.adcontroller.initBannerAd();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => homecontroller.onbackpress(context),
      child: Scaffold(
          drawer: const NavBar(),
          appBar: AppBar(
            leadingWidth: 120,
            leading: Row(
              children: [
                const SizedBox(
                  width: 20,
                ),
                Theme.of(context).brightness == Brightness.dark
                    ? Image.asset(
                        appnamedark,
                        width: 90,
                      )
                    : Image.asset(
                        appname,
                        width: 90,
                      ),
              ],
            ),
            automaticallyImplyLeading: false,
            actions: const [
              MenuBtn(),
              SizedBox(
                width: 22,
              )
            ],
          ),
          body: SafeArea(
              child: Obx(
            () => Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  top: 50,
                  child: homecontroller.adcontroller.isAdloaded.value
                      ? homecontroller.adcontroller.bannerAdWidget()
                      : Container(),
                ),
                Positioned(
                  bottom: 50,
                  child: homecontroller.issearch.value
                      ? Image.asset(
                          homecontroller.imageloader.value,
                          width: MediaQuery.of(context).size.width,
                        )
                      : Container(),
                )
              ],
            ),
          )),
          bottomSheet: Obx(
            () => InkWell(
              onTap: () {
                homecontroller.getrandomusers();
              },
              child: Container(
                width: double.infinity,
                height: 56,
                decoration: BoxDecoration(
                  color: const Color(0xffe94057),
                  borderRadius: BorderRadius.circular(0),
                ),
                child: Center(
                  child: Text(
                    homecontroller.issearch.value
                        ? 'Stop Search '
                        : 'Start Chat',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      height: 1.5,
                      color: const Color(0xffffffff),
                    ),
                  ),
                ),
              ),
            ),
          )),
    );
  }
}
