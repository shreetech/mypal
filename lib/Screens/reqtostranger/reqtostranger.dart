import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/constents/googlead.dart';
import 'package:mypal/model/reqmodel.dart';
import 'package:mypal/Screens/reqtostranger/reqtocntroller.dart';
import 'package:mypal/model/usermodel.dart';
import 'package:mypal/networkhendler/network_hendler.dart';
import 'package:mypal/widget/navbar.dart';
import 'package:mypal/widget/userslist.dart';

// ignore: must_be_immutable
class ToStranger extends StatefulWidget {
  const ToStranger({super.key});

  @override
  State<ToStranger> createState() => _ToStrangerState();
}

class _ToStrangerState extends State<ToStranger> {
  var reqtocontroller = Get.put(ReqtoController());
  var adcontroller = Get.find<GoogleADController>();
  @override
  void initState() {
    adcontroller.initBannerAd();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              () => reqtocontroller.reqtolist.isEmpty
                  ? Center(
                      child: Text(
                      "No pending friend Request",
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600, fontSize: 14),
                    ))
                  : SingleChildScrollView(
                      child: Column(
                        children: List.generate(
                          reqtocontroller.reqtolist.length,
                          (index) => listtoreq(
                            controller: reqtocontroller,
                            reqtodata: reqtocontroller.reqtolist[index],
                          ),
                        ),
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
    );
  }
}

// ignore: camel_case_types
class listtoreq extends StatefulWidget {
  final Reqdata reqtodata;
  final ReqtoController controller;
  const listtoreq({
    super.key,
    required this.reqtodata,
    required this.controller,
  });

  @override
  State<listtoreq> createState() => _listtoreqState();
}

// ignore: camel_case_types
class _listtoreqState extends State<listtoreq> {
  Rx<Data> frienddata = Data().obs;
  RxBool isloading = false.obs;
  @override
  void initState() {
    getfrienddetailes();
    super.initState();
  }

  getfrienddetailes() async {
    isloading(true);
    String fId = widget.reqtodata.fId ?? "";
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
                Fluttertoast.showToast(
                    msg: 'Please wait stranger not accepted your request',
                    fontSize: 16,
                    gravity: ToastGravity.CENTER);
              },
              name: frienddata.value.username ?? "",
              profilepic: frienddata.value.profile ?? "",
              time: DateTime.now(),
              active: frienddata.value.activeStatus ?? "",
            ),
    );
  }
}
