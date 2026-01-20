import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mypal/Screens/privacypolicy_termsofservice/webviewcontroller.dart';
import 'package:webview_flutter/webview_flutter.dart';

// ignore: must_be_immutable
class WebView extends StatelessWidget {
  WebView({super.key});
  var webviewcontroller = Get.put(WebviewController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: WebViewWidget(
          controller: webviewcontroller.webController,
        ),
      ),
    );
  }
}
