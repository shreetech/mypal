// ignore_for_file: must_be_immutable, camel_case_types

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/findfriends/findfriendscontroller.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/constents/googlead.dart';
import 'package:mypal/constents/images.dart';
import 'package:mypal/constents/needfuncations.dart';
import 'package:mypal/widget/buttomsheet.dart';

import 'package:mypal/widget/menubtn.dart';
import 'package:mypal/widget/navbar.dart';
import 'package:mypal/widget/searchtextfield.dart';
import 'package:mypal/widget/userslist.dart';

class FindFriends extends StatefulWidget {
  const FindFriends({super.key});

  @override
  State<FindFriends> createState() => _FindFriendsState();
}

class _FindFriendsState extends State<FindFriends> {
  var findfriendcontroller = Get.put(FindFriendController());
  var adcontroller = Get.find<GoogleADController>();
  @override
  void initState() {
    adcontroller.initBannerAd();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => findfriendcontroller.onbackpress(context),
      child: Scaffold(
        drawer: const NavBar(),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(
            "Find Friends",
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
          children: [
            const SizedBox(
              height: 20,
            ),
            Searchtextfield(
              findFriendController: findfriendcontroller,
              controller: findfriendcontroller.searchcontroller,
              hittext: 'Search',
              icon: Icons.search,
              inputType: TextInputType.name,
              paddingsiz: 40,
            ),
            const SizedBox(
              height: 25,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Obx(
                  () => Column(
                    children: List.generate(
                        findfriendcontroller.searchlist.length,
                        (index) => findfriendcontroller.searchlist[index].id ==
                                findfriendcontroller
                                    .homecontroller.loginuser.value.id
                            ? Container()
                            : userslist(
                                ontab: () {
                                  Get.bottomSheet(
                                    Container(
                                        color: Colors.white,
                                        width:
                                            MediaQuery.of(context).size.width,
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            const SizedBox(
                                              height: 20,
                                            ),
                                            Image.asset(
                                              appname,
                                              width: 80,
                                            ),
                                            const SizedBox(
                                              height: 20,
                                            ),
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: buttomsheettext(
                                                    bgcolor: primarycolor,
                                                    textcolor: Colors.white,
                                                    ontab: () {
                                                      findfriendcontroller
                                                          .friendrequest(
                                                              findfriendcontroller
                                                                  .searchlist[
                                                                      index]
                                                                  .id
                                                                  .toString());
                                                    },
                                                    text: 'Add Friend',
                                                  ),
                                                ),
                                                Expanded(
                                                  child: buttomsheettext(
                                                    bgcolor: Colors.black,
                                                    textcolor: Colors.white,
                                                    ontab: () {
                                                      Needfuncations.blackuser(
                                                          findfriendcontroller
                                                              .homecontroller
                                                              .loginuser
                                                              .value
                                                              .id
                                                              .toString(),
                                                          findfriendcontroller
                                                              .searchlist[index]
                                                              .id
                                                              .toString());
                                                    },
                                                    text: 'Block user',
                                                  ),
                                                )
                                              ],
                                            ),
                                            const SizedBox(
                                              height: 20,
                                            ),
                                          ],
                                        )),
                                  );
                                },
                                time: findfriendcontroller
                                        .searchlist[index].updatedAt ??
                                    DateTime.now(),
                                name: findfriendcontroller
                                        .searchlist[index].username ??
                                    "",
                                profilepic: findfriendcontroller
                                        .searchlist[index].profile ??
                                    "",
                                active: findfriendcontroller
                                        .searchlist[index].activeStatus ??
                                    "",
                              )),
                  ),
                ),
              ),
            ),
            Obx(
              () => adcontroller.isAdloaded.value
                  ? adcontroller.bannerAdWidget()
                  : Container(),
            ),
            const SizedBox(
              height: 10,
            )
          ],
        ),
      ),
    );
  }
}
