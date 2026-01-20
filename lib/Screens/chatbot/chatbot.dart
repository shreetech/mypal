import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mypal/Screens/chatbot/chatbotcontroller.dart';
import 'package:webview_flutter/webview_flutter.dart';

// ignore: must_be_immutable
class Chatbot extends StatelessWidget {
  Chatbot({super.key});
  var chatbotcontroller = Get.put(ChatbotController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(
          () => chatbotcontroller.islodaing.value
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : WebViewWidget(
                  controller: chatbotcontroller.webController,
                ),
        ),
      ),
    );
  }
}
