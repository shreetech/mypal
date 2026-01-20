import 'dart:convert';
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:mypal/constents/images.dart';
import 'package:mypal/model/fcmkeyupadetemodel.dart';
import 'package:mypal/model/reportmodel.dart';

import 'package:mypal/networkhendler/network_hendler.dart';

class Needfuncations {
  final friebasemessaging = FirebaseMessaging.instance;

  final androdchannel = const AndroidNotificationChannel(
      'high_importance_channel', 'High Importance Notification',
      description: 'This channel is used for important notification',
      importance: Importance.high,
      playSound: true);

  FlutterLocalNotificationsPlugin localnotifications =
      FlutterLocalNotificationsPlugin();

  static Future<String> getphoneinfo() async {
    RxString ipaddress = "".obs;
    try {
      var list = await NetworkInterface.list(
          includeLoopback: true, type: InternetAddressType.IPv4);
      for (var i = 0; i < list.length; i++) {
        if (list[i].name == "wlan0") {
          ipaddress.value = list[i].addresses[0].address;
          return list[i].addresses[0].address;
        }
      }
    } catch (e) {
      debugPrint(e.toString());
    }

    return ipaddress.value;
  }

  static Future<bool> newusercheck() async {
    String ip = await getphoneinfo();
    var reslut = await NetworkHandler.get('check_user_register_or_not/$ip');

    return reslut['success'];
  }

  Future<String?> fcmToken() async {
    await friebasemessaging.requestPermission();
    final fcmtoken = await friebasemessaging.getToken();
    return fcmtoken;
  }

  Future<void> fcmkeyupdate() async {
    String ip = await getphoneinfo();
    await friebasemessaging.requestPermission();
    final fcmtoken = await friebasemessaging.getToken();
    FcmupdateModel fcmupdateModel =
        FcmupdateModel(ip_address: ip, fcm_key: "$fcmtoken");
    var result =
        await NetworkHandler.post(fcmupdateModel.tomap(), 'fcm_key_update');

    debugPrint(result['message']);
  }

  static Future<void> blackuser(String uId, String fId) async {
    var result =
        await NetworkHandler.post({"": ""}, 'block_for_friend/$uId/$fId');
    if (result['success']) {
      Get.back();
      Fluttertoast.showToast(
          msg: result['message'], fontSize: 16, gravity: ToastGravity.CENTER);
    } else {
      Get.back();
      Fluttertoast.showToast(
          msg: 'An error occurred please try again later',
          fontSize: 16,
          gravity: ToastGravity.CENTER);
    }
  }

  static Future<void> reportuser(String uId, String fId, String report) async {
    ReportModel reportModel = ReportModel(u_id: uId, f_id: fId, report: report);
    var result =
        await NetworkHandler.post(reportModel.tomap(), 'report_for_friend');
    if (result['success']) {
      Get.back();
      Fluttertoast.showToast(
          msg: result['data'], fontSize: 16, gravity: ToastGravity.CENTER);
    } else {
      Get.back();
      Fluttertoast.showToast(
          msg: 'An error occurred please try again later',
          fontSize: 16,
          gravity: ToastGravity.CENTER);
    }
  }

  static const IconData rupee = IconData(0xf05db, fontFamily: 'MaterialIcons');

  Future<void> handlebackgroundmessage(RemoteMessage message) async {
    RemoteNotification? notification = message.notification;
    if (notification != null) {
      debugPrint("Notification received when app in background");
    }
  }

  Future<void> firebaseinit() async {
    initpushNotifications();
    initlocalNotification();
  }

  void handlemessage(RemoteMessage? message) {
    if (message == null) return;
  }

  Future initpushNotifications() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
            alert: true, badge: true, sound: true);
    FirebaseMessaging.instance
        .getInitialMessage()
        .then((value) => handlemessage(value));
    FirebaseMessaging.onMessageOpenedApp
        .listen((event) => handlemessage(event));
    FirebaseMessaging.onBackgroundMessage(
        (message) => handlebackgroundmessage(message));
    FirebaseMessaging.onMessage.listen((event) {
      final nodification = event.notification;
      if (nodification == null) return;
      localnotifications.show(
          nodification.hashCode,
          nodification.title,
          nodification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
                androdchannel.id, androdchannel.name,
                channelDescription: androdchannel.description, icon: appname),
          ),
          payload: jsonEncode(event.toMap()));
    });
  }

  Future initlocalNotification() async {
    const android = AndroidInitializationSettings(appname);
    const setting = InitializationSettings(android: android);
    await localnotifications.initialize(
      setting,
      onDidReceiveNotificationResponse: (details) {
        final message = RemoteMessage.fromMap(jsonDecode("$details"));
        handlemessage(message);
      },
    );
    final platform = localnotifications.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await platform!.createNotificationChannel(androdchannel);
  }
}
