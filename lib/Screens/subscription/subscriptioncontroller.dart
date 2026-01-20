import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:mypal/Screens/home/homecontroller.dart';
import 'package:mypal/Screens/subscription/paymentmodel.dart';
import 'package:mypal/Screens/subscription/planmodel.dart';
import 'package:mypal/constents/googlead.dart';
import 'package:mypal/networkhendler/network_hendler.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class SubscripitionController extends GetxController {
  RxList<PlanList> planlist = <PlanList>[].obs;
  String os = Platform.operatingSystem;
  late Razorpay razorpay;
  RxInt planindex = 0.obs;
  var homecontroller = Get.find<HomeController>();
  var adcontroller = Get.find<GoogleADController>();
  getplan() async {
    var result = await NetworkHandler.get('get_all_price_plan');

    if (result['success']) {
      PlanModel planModel = PlanModel.fromJson(result);
      planlist.value = planModel.data ?? [];
    }
  }

  initrazorpay() {
    razorpay = Razorpay();
    razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, paymentsuccess);
    razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, paymentonerror);
    razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, externalwallet);
  }

  void paymentsuccess(PaymentSuccessResponse response) async {
    Fluttertoast.showToast(msg: 'payment successful', timeInSecForIosWeb: 4);
    PaymentModel paymentModel = PaymentModel(
        u_id: homecontroller.loginuser.value.id.toString(),
        pid: planlist[planindex.value].id.toString(),
        transection_id: response.paymentId.toString(),
        amount: planlist[planindex.value].amount.toString(),
        status: '1');
    var result =
        await NetworkHandler.post(paymentModel.tomap(), 'subscription');
    if (result['success']) {
      adcontroller.getativeplan(homecontroller.loginuser.value.id.toString());
    }
  }

  void paymentonerror(PaymentFailureResponse response) async {
    Fluttertoast.showToast(
        msg: 'payment failur  ${response.code} ${response.message} ',
        timeInSecForIosWeb: 4);
    PaymentModel paymentModel = PaymentModel(
        u_id: homecontroller.loginuser.value.id.toString(),
        pid: planlist[planindex.value].id.toString(),
        transection_id: response.message.toString(),
        amount: planlist[planindex.value].amount.toString(),
        status: '0');
    var result =
        await NetworkHandler.post(paymentModel.tomap(), 'subscription');
    if (result['success']) {}
  }

  void externalwallet(ExternalWalletResponse response) {
    Fluttertoast.showToast(
        msg: 'ExternalWallet is: ${response.walletName} ',
        timeInSecForIosWeb: 4);
  }

  void makepayment(int amount) async {
    var options = {
      'key': 'rzp_live_LWoVEijt4ALV6g',
      'amount': (amount * 100),
      'currency': 'INR',
      'name': "MyPal",
      "theme.color": "#E94057",
      'description': 'mypal',
      'timeout': 0,
      'prefill': {'contact': '1', 'email': '123'}
    };

    try {
      razorpay.open(options);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  void onInit() {
    getplan();
    initrazorpay();
    super.onInit();
  }

  @override
  void onClose() {
    razorpay.clear();
    super.onClose();
  }
}
