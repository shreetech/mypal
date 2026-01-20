import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mypal/constents/images.dart';

class NetworkConnection extends GetxController {
  final Connectivity connectivity = Connectivity();

  @override
  void onInit() {
    connectivity.onConnectivityChanged.listen(updateConnectionStatus);
    super.onInit();
  }

  void updateConnectionStatus(ConnectivityResult connectivityResult) {
    if (connectivityResult == ConnectivityResult.none) {
      Get.dialog(
          barrierDismissible: false,
          Dialog(
            backgroundColor: Colors.transparent,
            child: WillPopScope(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(
                        height: 10,
                      ),
                      Center(
                        child: Text(
                          "No Internet Connection",
                          style: TextStyle(
                              color: Colors.red[900],
                              fontWeight: FontWeight.w600,
                              fontSize: 20),
                        ),
                      ),
                      Divider(
                        color: Colors.red[900],
                        thickness: 1,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Image.asset(
                        no_network,
                        height: 300,
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Divider(
                        color: Colors.red[900],
                        thickness: 1,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "Please check your connection again,or connect to wi-fi.",
                          style: TextStyle(color: Colors.red[900]),
                          textAlign: TextAlign.justify,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                ),
                onWillPop: () async => false),
          ));
    } else {
      Get.back();
    }
  }
}
