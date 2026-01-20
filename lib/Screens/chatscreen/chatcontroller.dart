import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/home/homecontroller.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/constents/images.dart';
import 'package:mypal/model/messagesmodel.dart';
import 'package:mypal/model/usermodel.dart';
import 'package:mypal/networkhendler/network_hendler.dart';
import 'package:mypal/routers/app_routers.dart';
// ignore: library_prefixes
import 'package:socket_io_client/socket_io_client.dart' as IO;

class ChatController extends GetxController {
  Rx<Data> chatuser = Data().obs;
  RxList<Messagedata> messagelist = <Messagedata>[].obs;
  TextEditingController messagecontroller = TextEditingController();
  var homecontroller = Get.find<HomeController>();
  late IO.Socket socket;
  RxString msgtype = ''.obs;

  sendmasg() async {
    socket.emit('message', {
      'message': messagecontroller.text.trim(),
      'sender': homecontroller.loginuser.value.id,
      'receiver': '${chatuser.value.id}',
      'msg_type': msgtype.value == 'r' ? "randomchat" : ""
    });
    messagecontroller.text = "";
    if (msgtype.value == 'r') {
      getrandomallmesage(chatuser.value.id.toString());
    } else {
      getfriendallmsg(chatuser.value.id.toString());
    }
  }

  getrandomallmesage(String friendid) async {
    var result = await NetworkHandler.get(
        'getRandomChatMsgs/${homecontroller.loginuser.value.id}/$friendid');

    if (result['success']) {
      MessageModel messageModel = MessageModel.fromJson(result);
      messagelist.value = messageModel.data ?? [];
    } else {
      messagelist.clear();
    }
  }

  deleteRandomChat(String fid) async {
    var result = await NetworkHandler.get(
        'deleteRandomChat/${homecontroller.loginuser.value.id}/$fid');
    if (result['success']) {
      Get.delete<ChatController>();
      Get.toNamed(AppRoutet.homescreen);
    }
  }

  getfriendallmsg(String friendid) async {
    var result = await NetworkHandler.get(
        'getStrangerChatMsgs/${homecontroller.loginuser.value.id}/$friendid');
    if (result['success']) {
      MessageModel messageModel = MessageModel.fromJson(result);
      messagelist.value = messageModel.data ?? [];
    } else {
      messagelist.clear();
    }
  }

  Future<bool> onWillPop(BuildContext context) async {
    if (msgtype.value == 'r') {
      Get.dialog(Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Dialog(
          child: Container(
            height: 200,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(15)),
            padding: const EdgeInsets.all(10),
            child: Column(children: [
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
              Text(
                "Are you sure quit the chat",
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    color: Colors.black),
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        if (msgtype.value == 'r') {
                          deleteRandomChat(chatuser.value.id.toString());
                        } else {}
                      },
                      child: Container(
                        height: 50,
                        color: primarycolor,
                        child: Center(
                          child: Text(
                            "Yes",
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        height: 50,
                        color: colorgrey,
                        child: Center(
                          child: Text(
                            "No",
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: Colors.black),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ]),
          ),
        ),
      ));
    } else {
      Get.delete<ChatController>();
      Get.toNamed(AppRoutet.chatlist);
    }

    return false;
  }

  @override
  void onInit() {
    chatuser = Get.arguments['chatuser'];
    msgtype.value = Get.arguments['m_type'];
    socket = IO.io('http://192.168.0.2:3000',
        IO.OptionBuilder().setTransports(['websocket']).build());
    socket.on('message', (data) {});

    if (msgtype.value == 'r') {
      getrandomallmesage(chatuser.value.id.toString());
    } else {
      getfriendallmsg(chatuser.value.id.toString());
    }

    Timer.periodic(const Duration(seconds: 2), (timer) {
      if (msgtype.value == 'r') {
        getrandomallmesage(chatuser.value.id.toString());
      } else {
        getfriendallmsg(chatuser.value.id.toString());
      }
    });
    super.onInit();
  }
}
