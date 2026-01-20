// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:mypal/Screens/chatscreen/chatcontroller.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/constents/googlead.dart';
import 'package:mypal/constents/images.dart';
import 'package:mypal/constents/needfuncations.dart';
import 'package:mypal/networkhendler/network_hendler.dart';
import 'package:mypal/widget/Reportdilog.dart';
import 'package:mypal/widget/buttomsheet.dart';

import 'package:mypal/widget/navbar.dart';

// ignore: must_be_immutable
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  var chatcontroller = Get.put(ChatController());
  var adcontroller = Get.find<GoogleADController>();
  @override
  void initState() {
    adcontroller.initBannerAd();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => chatcontroller.onWillPop(context),
      child: Scaffold(
        drawer: const NavBar(),
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: Row(children: [
            const SizedBox(
              width: 20,
            ),
            InkWell(
              onTap: () {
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
                              bgcolor: primarycolor,
                              textcolor: Colors.white,
                              text: 'Report',
                              ontab: () {
                                Get.dialog(Dialog(
                                  child: ReportDialog(),
                                ));
                              },
                            ),
                          ),
                          Expanded(
                            child: buttomsheettext(
                              bgcolor: Colors.black,
                              textcolor: Colors.white,
                              text: 'Block user',
                              ontab: () {
                                Needfuncations.blackuser(
                                    chatcontroller
                                        .homecontroller.loginuser.value.id
                                        .toString(),
                                    chatcontroller.chatuser.value.id
                                        .toString());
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
              child: const Icon(
                Icons.more_vert,
                size: 25,
                color: primarycolor,
              ),
            ),
            const SizedBox(
              width: 5,
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 15.0),
              child: VerticalDivider(
                width: 5,
                thickness: 1,
                color: primarycolor,
              ),
            ),
          ]),
          title: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  image: DecorationImage(
                      image: NetworkImage(
                        NetworkHandler.buildImageUrl(
                            '${chatcontroller.chatuser.value.profile}'),
                      ),
                      fit: BoxFit.cover),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${chatcontroller.chatuser.value.username}",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      color: primarycolor,
                      fontSize: 20,
                    ),
                  ),
                  // const SizedBox(
                  //   height: 5,
                  // ),
                  // Padding(
                  //   padding: const EdgeInsets.only(left: 5.0),
                  //   child: Text(
                  //     "Typing",
                  //     style: GoogleFonts.poppins(
                  //         fontWeight: FontWeight.w400,
                  //         fontSize: 12,
                  //         color: Colors.grey),
                  //   ),
                  // ),
                ],
              )
            ],
          ),
          actions: [
            InkWell(
              onTap: () {
                chatcontroller.onWillPop(context);
              },
              child: const Icon(
                Icons.close,
                color: primarycolor,
                size: 30,
              ),
            ),
            const SizedBox(
              width: 25,
            )
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(
                height: 20,
              ),
              Expanded(
                child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20.0, vertical: 5),
                    child: Obx(
                      () => SingleChildScrollView(
                        child: Column(
                          children: List.generate(
                              chatcontroller.messagelist.length,
                              (index) => ChatView(
                                    chatController: chatcontroller,
                                    msg: chatcontroller
                                            .messagelist[index].message ??
                                        "",
                                    sId: chatcontroller
                                            .messagelist[index].senderId ??
                                        "",
                                    time: chatcontroller
                                            .messagelist[index].createdAt ??
                                        DateTime.now(),
                                  )),
                        ),
                      ),
                    )),
              ),
              Obx(
                () => adcontroller.isAdloaded.value
                    ? adcontroller.bannerAdWidget()
                    : Container(),
              ),
              const SizedBox(
                height: 90,
              ),
            ],
          ),
        ),
        bottomSheet: Container(
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 0),
          height: 80,
          child: Row(
            children: [
              Expanded(
                child: chattextfield(
                  controller: chatcontroller.messagecontroller,
                ),
              ),
              const SizedBox(
                width: 15,
              ),
              InkWell(
                onTap: () {
                  if (chatcontroller.messagecontroller.text.trim().isEmpty) {
                  } else {
                    chatcontroller.sendmasg();
                  }
                },
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: colorgrey)),
                  child: Center(
                    child: Image.asset(
                      msgsend,
                      width: 18,
                      height: 18,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class chattextfield extends StatelessWidget {
  final TextEditingController controller;
  const chattextfield({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: false,
      controller: controller,
      onTapOutside: (event) {
        FocusScope.of(context).unfocus();
      },
      style: GoogleFonts.poppins(
        fontWeight: FontWeight.w400,
        fontSize: 14,
      ),
      decoration: InputDecoration(
        suffixIcon: InkWell(
          onTap: () {
            Fluttertoast.showToast(
                msg: 'This feature coming soon',
                fontSize: 16,
                gravity: ToastGravity.CENTER);
          },
          child: Image.asset(
            filesend,
            scale: 4,
          ),
        ),
        hintText: "Your message",
        hintStyle: GoogleFonts.poppins(
            fontWeight: FontWeight.w400, fontSize: 14, color: colorgrey),
        enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: colorgrey),
            borderRadius: BorderRadius.circular(15)),
        focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: colorgrey),
            borderRadius: BorderRadius.circular(15)),
        errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: colorgrey),
            borderRadius: BorderRadius.circular(15)),
      ),
    );
  }
}

class ChatView extends StatelessWidget {
  final String msg;
  final String sId;
  final DateTime time;
  final ChatController chatController;
  const ChatView({
    super.key,
    required this.msg,
    required this.sId,
    required this.time,
    required this.chatController,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        children: [
          Align(
            alignment:
                sId != '${chatController.homecontroller.loginuser.value.id}'
                    ? Alignment.centerLeft
                    : Alignment.centerRight,
            child: Padding(
              padding:
                  sId != '${chatController.homecontroller.loginuser.value.id}'
                      ? EdgeInsets.only(
                          right: MediaQuery.of(context).size.width / 3.5)
                      : EdgeInsets.only(
                          left: MediaQuery.of(context).size.width / 3.5,
                        ),
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                    color: sId !=
                            '${chatController.homecontroller.loginuser.value.id}'
                        ? Theme.of(context).brightness == Brightness.dark
                            ? primarycolor
                            : primarycolor.withOpacity(0.2)
                        : colorgrey.withOpacity(0.5),
                    borderRadius: sId !=
                            '${chatController.homecontroller.loginuser.value.id}'
                        ? const BorderRadius.only(
                            bottomRight: Radius.circular(15),
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(15))
                        : const BorderRadius.only(
                            bottomLeft: Radius.circular(15),
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(15))),
                child: Text(
                  msg,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment:
                sId != '${chatController.homecontroller.loginuser.value.id}'
                    ? Alignment.centerLeft
                    : Alignment.centerRight,
            child: Text(
              DateFormat('hh:mm a').format(
                time.toLocal(),
              ),
              style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Colors.grey,
                  fontWeight: FontWeight.w400),
            ),
          )
        ],
      ),
    );
  }
}
