import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/friendslist/friendslistcontroller.dart';

import 'package:mypal/constents/colors.dart';
import 'package:mypal/constents/googlead.dart';
import 'package:mypal/routers/app_routers.dart';

import 'package:mypal/widget/friendslistbtn.dart';
import 'package:mypal/widget/menubtn.dart';
import 'package:mypal/widget/navbar.dart';

class FriendsList extends StatefulWidget {
  const FriendsList({super.key});

  @override
  State<FriendsList> createState() => _FriendsListState();
}

class _FriendsListState extends State<FriendsList> {
  var friendlistcontroller = Get.put(FriendslistController());
  var adcontroller = Get.find<GoogleADController>();
  @override
  void initState() {
    adcontroller.initBannerAd();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => friendlistcontroller.onbackpress(context),
      child: Scaffold(
        drawer: const NavBar(),
        appBar: AppBar(
          centerTitle: true,
          automaticallyImplyLeading: false,
          title: Text(
            "Friends List",
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w500, fontSize: 20, color: primarycolor),
          ),
          actions: const [
            MenuBtn(),
            SizedBox(
              width: 22,
            )
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                const SizedBox(
                  height: 10,
                ),
                Obx(
                  () => adcontroller.isAdloaded.value
                      ? adcontroller.bannerAdWidget()
                      : Container(),
                ),
              ],
            ),
            Column(
              children: [
                friendslistbtn(
                  ontab: () {
                    Get.toNamed(AppRoutet.chatlist);
                  },
                  text: 'Chat',
                ),
                friendslistbtn(
                  ontab: () {
                    Get.toNamed(AppRoutet.tostranger);
                  },
                  text: 'Request to stranger',
                ),
                friendslistbtn(
                  ontab: () {
                    Get.toNamed(AppRoutet.fromstranger);
                  },
                  text: 'Received from stranger',
                ),
              ],
            ),
            Container()
          ],
        ),
      ),
    );
  }
}
