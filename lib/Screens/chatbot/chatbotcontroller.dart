import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ChatbotController extends GetxController {
  late WebViewController webController;
  RxBool islodaing = false.obs;

  @override
  void onInit() {
    webController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {
            islodaing.value = true;
          },
          onPageFinished: (String url) {
            islodaing(false);
          },
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith('https://www.youtube.com/')) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(
          Uri.parse('https://tawk.to/chat/617bd3c186aee40a5738f723/1fj5r6b3b'));
    super.onInit();
  }
}
