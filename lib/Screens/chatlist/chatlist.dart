import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/chatlist/chatlistcontroller.dart';
import 'package:mypal/Screens/chatlist/lastmsgmodel.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/model/reqmodel.dart';
import 'package:mypal/model/usermodel.dart';
import 'package:mypal/networkhendler/network_hendler.dart';
import 'package:mypal/routers/app_routers.dart';
import 'package:mypal/widget/navbar.dart';
import 'package:mypal/widget/userslist.dart';

// ignore: must_be_immutable
class ChatList extends StatelessWidget {
  ChatList({super.key});
  var chatlistcontroller = Get.put(ChatlistController());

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
          automaticallyImplyLeading: false,
          centerTitle: true,
          leading: InkWell(
            onTap: () {
              Get.toNamed(AppRoutet.friendlist);
            },
            child: const Icon(
              Icons.arrow_back_ios,
              size: 36,
              color: primarycolor,
            ),
          ),
          title: Text(
            "Chat",
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w500, fontSize: 20, color: primarycolor),
          ),
        ),
        body: Column(
          children: [
            const SizedBox(
              height: 25,
            ),
            Obx(
              () => Expanded(
                child: chatlistcontroller.chatlist.isEmpty
                    ? Center(
                        child: Text(
                          "No friends an your chat list",
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600, fontSize: 14),
                        ),
                      )
                    : SingleChildScrollView(
                        child: Obx(
                          () => Column(
                            children: List.generate(
                                chatlistcontroller.chatlist.length,
                                (index) => listchat(
                                    reqtodata:
                                        chatlistcontroller.chatlist[index],
                                    controller: chatlistcontroller)),
                          ),
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ignore: camel_case_types
class listchat extends StatefulWidget {
  final Reqdata reqtodata;
  final ChatlistController controller;
  const listchat({
    super.key,
    required this.reqtodata,
    required this.controller,
  });

  @override
  State<listchat> createState() => _listchatState();
}

// ignore: camel_case_types
class _listchatState extends State<listchat> {
  Rx<Data> frienddata = Data().obs;
  RxBool isloading = false.obs;
  Rx<Lastmes> lastmsg = Lastmes().obs;
  @override
  void initState() {
    getfrienddetailes();
    super.initState();
  }

  getfrienddetailes() async {
    isloading(true);
    RxString fId = ''.obs;
    if (widget.controller.homecontroller.loginuser.value.id.toString() ==
        widget.reqtodata.fId) {
      fId.value = widget.reqtodata.uId ?? "";
    } else {
      fId.value = widget.reqtodata.fId ?? "";
    }

    var result = await NetworkHandler.get('id_to_getMyDetail/${fId.value}');
    if (result['success']) {
      UserModel userModel = UserModel.fromJson(result);
      frienddata.value = userModel.data!;
      getlastmsg(fId.value);
      isloading(false);
    }
  }

  getlastmsg(String uid) async {
    var result = await NetworkHandler.get(
        'getLastMsg/${widget.controller.homecontroller.loginuser.value.id.toString()}/$uid');

    if (result['success']) {
      LastMsgModel lastMsgModel = LastMsgModel.fromJson(result);
      lastmsg.value = lastMsgModel.data!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => isloading.value
          ? Container()
          : userslist(
              ontab: () {
                Get.toNamed(AppRoutet.chatscreen,
                    arguments: {'m_type': 'f', 'chatuser': frienddata});
              },
              name: frienddata.value.username ?? "",
              profilepic: frienddata.value.profile ?? "",
              lastmsg: lastmsg.value.message ?? "",
              time: DateTime.now(),
              active: frienddata.value.activeStatus ?? "",
            ),
    );
  }
}
