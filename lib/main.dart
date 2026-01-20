import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:mypal/constents/needfuncations.dart';
import 'package:mypal/constents/mythemes.dart';
import 'package:mypal/constents/themeservice.dart';
import 'package:mypal/dependency_injection.dart';
import 'package:mypal/routers/app_routers.dart';
// ignore: library_prefixes
import 'package:socket_io_client/socket_io_client.dart' as IO;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  Needfuncations().firebaseinit();
  MobileAds.instance.initialize();
  FirebaseMessaging.onBackgroundMessage(
      (message) => Needfuncations().handlebackgroundmessage(message));
  String ip = await Needfuncations.getphoneinfo();
  Needfuncations().fcmkeyupdate();

  final IO.Socket socket = IO.io('  ',
      IO.OptionBuilder().setTransports(['websocket']).build());
  socket.onConnect((data) {
    debugPrint("chat connect $data");
    socket.emit("/connectuser", ip);
  });

  socket.onConnectError((data) => debugPrint('connection error1: $data'));

  socket.onDisconnect((ip) {
    socket.emit("disconnectuser", ip);
    debugPrint('chat disconnect $ip');
  });
  // ignore: avoid_print
  socket.on('message', (data) => print(data));
  await GetStorage.init();
  runApp(GetMaterialApp(
    themeMode: ThemeService().getThememode(),
    darkTheme: MyThemes.darkTheme,
    theme: MyThemes.lightTheme,
    builder: FToastBuilder(),
    debugShowCheckedModeBanner: false,
    initialRoute: AppRoutet.splash,
    getPages: AppRoutet.approuters,
  ));
  DependencyInjection.init();
}
