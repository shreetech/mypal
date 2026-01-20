import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/reqfromstranger/reqfromcontroller.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/constents/googlead.dart';

import 'package:mypal/model/reqmodel.dart';
import 'package:mypal/model/usermodel.dart';
import 'package:mypal/networkhendler/network_hendler.dart';
import 'package:mypal/routers/app_routers.dart';
import 'package:mypal/widget/navbar.dart';
import 'package:mypal/widget/userslist.dart';

// ignore: must_be_immutable
class FromStranger extends StatefulWidget {
  const FromStranger({super.key});

  @override
  State<FromStranger> createState() => _FromStrangerState();
}

class _FromStrangerState extends State<FromStranger> {
  var reqfromcontroller = Get.put(ReqfromController());
  var adcontroller = Get.find<GoogleADController>();
  @override
  void initState() {
    adcontroller.initBannerAd();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.toNamed(AppRoutet.friendlist);
        return false;
      },
      child: Scaffold(
        drawer: const NavBar(),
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
                    size: 36,
                    color: primarycolor,
                  ),
                ),
              ),
            ],
          ),
          automaticallyImplyLeading: false,
          centerTitle: true,
          title: Text(
            "Friends Request",
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w500, fontSize: 20, color: primarycolor),
          ),
        ),
        body: Column(
          children: [
            const SizedBox(
              height: 25,
            ),
            Expanded(
              child: Obx(
                () => reqfromcontroller.reqfromlist.isEmpty
                    ? Center(
                        child: Text(
                        "No  new friend Request received",
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600, fontSize: 14),
                      ))
                    : SingleChildScrollView(
                        child: Column(
                          children: List.generate(
                              reqfromcontroller.reqfromlist.length,
                              (index) => listfromreq(
                                  reqtodata:
                                      reqfromcontroller.reqfromlist[index],
                                  controller: reqfromcontroller)),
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
      ),
    );
  }
}

// ignore: camel_case_types
class listfromreq extends StatefulWidget {
  final Reqdata reqtodata;
  final ReqfromController controller;
  const listfromreq({
    super.key,
    required this.reqtodata,
    required this.controller,
  });

  @override
  State<listfromreq> createState() => _listfromreqState();
}

// ignore: camel_case_types
class _listfromreqState extends State<listfromreq> {
  Rx<Data> frienddata = Data().obs;
  RxBool isloading = false.obs;
  @override
  void initState() {
    getfrienddetailes();
    super.initState();
  }

  getfrienddetailes() async {
    isloading(true);

    String fId = widget.reqtodata.uId ?? "";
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
          : userslist(
              ontab: () {
                widget.controller.requeststatuscheck(
                    frienddata.value.id.toString(), frienddata.value);
              },
              name: frienddata.value.username ?? "",
              profilepic: frienddata.value.profile ?? "",
              time: DateTime.now(),
              active: frienddata.value.activeStatus ?? "",
            ),
    );
  }
}
