// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/blockedusers/blockedusercontroller.dart';
import 'package:mypal/Screens/blockedusers/blockedusermodel.dart';
import 'package:mypal/Screens/home/homecontroller.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/constents/googlead.dart';
import 'package:mypal/constents/images.dart';
import 'package:mypal/constents/needfuncations.dart';
import 'package:mypal/model/usermodel.dart';
import 'package:mypal/networkhendler/network_hendler.dart';
import 'package:mypal/widget/blockeduserwidget.dart';
import 'package:mypal/widget/buttomsheet.dart';

// ignore: must_be_immutable
class BlockedUsers extends StatefulWidget {
  const BlockedUsers({super.key});

  @override
  State<BlockedUsers> createState() => _BlockedUsersState();
}

class _BlockedUsersState extends State<BlockedUsers> {
  var blockedcontroller = Get.put(BlcokedUserController());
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
          leadingWidth: 100,
          leading: Row(
            children: [
              const SizedBox(
                width: 20,
              ),
              InkWell(
                onTap: () {
                  Get.back();
                },
                child: const Center(
                  child: Icon(
                    Icons.arrow_back_ios,
                    size: 26,
                    color: primarycolor,
                  ),
                ),
              ),
            ],
          ),
          automaticallyImplyLeading: false,
          centerTitle: true,
          title: Text(
            "Blocked Friends",
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w500, fontSize: 20, color: primarycolor),
          ),
        ),
        body: Obx(
          () => blockedcontroller.isloading.value
              ? Container()
              : Column(
                  children: [
                    const SizedBox(
                      height: 25,
                    ),
                    Expanded(
                      child: Obx(
                        () => blockedcontroller.blocklist.isEmpty
                            ? Center(
                                child: Text(
                                  "No Blocklist",
                                  style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16),
                                ),
                              )
                            : SingleChildScrollView(
                                child: Column(
                                  children: List.generate(
                                      blockedcontroller.blocklist.length,
                                      (index) => listblockuser(
                                            controller: blockedcontroller,
                                            blockuserdata: blockedcontroller
                                                .blocklist[index],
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
                    ),
                  ],
                ),
        ));
  }
}

class listblockuser extends StatefulWidget {
  final BlockeduserList blockuserdata;
  final BlcokedUserController controller;

  const listblockuser({
    super.key,
    required this.blockuserdata,
    required this.controller,
  });

  @override
  State<listblockuser> createState() => _listblockuserState();
}

class _listblockuserState extends State<listblockuser> {
  Rx<Data> frienddata = Data().obs;
  RxBool isloading = false.obs;
  var homecontroller = Get.find<HomeController>();
  @override
  void initState() {
    getfrienddetailes();
    super.initState();
  }

  getfrienddetailes() async {
    isloading(true);

    String fId = widget.blockuserdata.blockedUserId ?? "";
    var result = await NetworkHandler.get('id_to_getMyDetail/$fId');
    if (result['success']) {
      UserModel userModel = UserModel.fromJson(result);
      frienddata.value = userModel.data!;
      isloading(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => isloading.value
          ? Container()
          : blockeduserswidget(
              ontab: () {
                Get.bottomSheet(Container(
                  color: Colors.white,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(
                        height: 20,
                      ),
                      Image.asset(
                        appname,
                        width: 70,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: buttomsheettext(
                              bgcolor: Colors.black,
                              textcolor: Colors.white,
                              text: 'Unblock user',
                              ontab: () {
                                Needfuncations.blackuser(
                                    homecontroller.loginuser.value.id
                                        .toString(),
                                    frienddata.value.id.toString());
                                widget.controller.getmyblocklist();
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
              },
              name: frienddata.value.username ?? "",
              profilepic: frienddata.value.profile ?? "",
            ),
    );
  }
}
