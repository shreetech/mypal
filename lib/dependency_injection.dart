import 'package:get/get.dart';
import 'package:mypal/constents/googlead.dart';
import 'package:mypal/networkhendler/network_connection_checker.dart';

class DependencyInjection {
  static void init() {
    Get.put<NetworkConnection>(NetworkConnection(), permanent: true);
    Get.put<GoogleADController>(GoogleADController(), permanent: true);
  }
}
