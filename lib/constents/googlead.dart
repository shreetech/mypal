import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:mypal/model/plandetailsmodel.dart';
import 'package:mypal/networkhendler/network_hendler.dart';

class GoogleADController extends GetxController {
  late BannerAd bannerAd;
  RxBool isAdloaded = false.obs;
  late InterstitialAd interstitialAd;
  RxBool intAdloaded = false.obs;
  RxList<Plandetail> plandetails = <Plandetail>[].obs;
  RxBool inPlan = false.obs;
  var bannerAdid = 'ca-app-pub-3940256099942544/6300978111'; //test ad id
  var interstitialAdid = 'ca-app-pub-3940256099942544/1033173712'; //testid

  initBannerAd() {
    bannerAd = BannerAd(
        size: AdSize.fullBanner,
        adUnitId: bannerAdid,
        listener: BannerAdListener(
          onAdLoaded: (ad) {
            isAdloaded(true);
          },
          onAdFailedToLoad: (ad, error) {
            ad.dispose();
            debugPrint("AD error : $error");
          },
        ),
        request: const AdRequest());
    bannerAd.load();
  }

  iniinterstitialad() {
    InterstitialAd.load(
      adUnitId: interstitialAdid,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          interstitialAd = ad;
          intAdloaded(true);
          interstitialAd.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              if (Platform.isAndroid) {
                SystemNavigator.pop();
              } else if (Platform.isIOS) {
                exit(0);
              }
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              ad.dispose();
            },
          );
        },
        onAdFailedToLoad: (error) {
          interstitialAd.dispose();
        },
      ),
    );
  }

  Widget bannerAdWidget() {
    return StatefulBuilder(
      builder: (context, setState) => Container(
        width: bannerAd.size.width.toDouble(),
        height: bannerAd.size.height.toDouble(),
        alignment: Alignment.center,
        child: AdWidget(ad: bannerAd),
      ),
    );
  }

  getativeplan(String id) async {
    var result = await NetworkHandler.get('get_my_active_plan/$id');
    inPlan.value = result['success'];
    if (result['success']) {
      PlandetailsModel plandetailsModel = PlandetailsModel.fromJson(result);
      plandetails.value = plandetailsModel.data ?? [];
    }
  }

  @override
  void onInit() {
    initBannerAd();
    iniinterstitialad();
    super.onInit();
  }
}
