import 'package:get/get.dart';
import 'package:mypal/Screens/blockedusers/blockedusers.dart';
import 'package:mypal/Screens/chatbot/chatbot.dart';
import 'package:mypal/Screens/chatlist/chatlist.dart';
import 'package:mypal/Screens/chatscreen/chat.dart';
import 'package:mypal/Screens/faq/faq.dart';
import 'package:mypal/Screens/findfriends/findfriends.dart';
import 'package:mypal/Screens/friendslist/friendslist.dart';
import 'package:mypal/Screens/home/home.dart';
import 'package:mypal/Screens/matching/matching.dart';
import 'package:mypal/Screens/privacypolicy_termsofservice/webview.dart';
import 'package:mypal/Screens/profileupdate/profileupdate.dart';
import 'package:mypal/Screens/reportuserlist/reportuser.dart';
import 'package:mypal/Screens/reqfromstranger/reqfromstranger.dart';
import 'package:mypal/Screens/reqtostranger/reqtostranger.dart';
import 'package:mypal/Screens/setting/setting.dart';
import 'package:mypal/Screens/splash/splash.dart';
import 'package:mypal/Screens/subscription/subscriptiondatail.dart';
import 'package:mypal/Screens/subscription/subscriptionplan.dart';

class AppRoutet {
  static String splash = '/splash';
  static String getsplash() => splash;
  static String homescreen = '/homescreen';
  static String gethomescreen() => homescreen;
  static String chatscreen = '/chatscreen';
  static String getchatscreen() => chatscreen;
  static String findfriend = '/findfriend';
  static String getfindfriend() => findfriend;
  static String friendlist = '/friendlist';
  static String getfriendlist() => friendlist;
  static String chatlist = '/chatlist';
  static String getchatlist() => chatlist;
  static String tostranger = '/tostranger';
  static String gettostranger() => tostranger;
  static String fromstranger = '/fromstranger';
  static String getfromstranger() => fromstranger;
  static String reqtorespons = '/reqtorespons';
  static String getreqtorespons() => reqtorespons;
  static String reqfromrespons = '/reqfromrespons';
  static String getreqfromrespons() => reqfromrespons;
  static String matching = '/matching';
  static String getmatching() => matching;
  static String profile = '/profile';
  static String getprofile() => profile;
  static String setting = '/setting';
  static String getsetting() => setting;
  static String faq = '/faq';
  static String getfaq() => faq;
  static String subscription = '/subscription';
  static String getsubscription() => subscription;
  static String webview = '/webview';
  static String getwebview() => webview;
  static String blocked = '/blocked';
  static String getblocked() => blocked;
  static String reported = '/reported';
  static String getreported() => reported;
  static String chatbot = '/chatbot';
  static String getchatbot() => chatbot;
  static String plandetail = '/plandetail';
  static String getplandetail() => plandetail;
  static List<GetPage> approuters = [
    GetPage(
      name: splash,
      page: () => Splash(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: homescreen,
      page: () => const Home(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: chatscreen,
      page: () => const ChatScreen(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: findfriend,
      page: () => const FindFriends(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: friendlist,
      page: () => const FriendsList(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: chatlist,
      page: () => ChatList(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: tostranger,
      page: () => const ToStranger(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: fromstranger,
      page: () => const FromStranger(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: matching,
      page: () => const Matching(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: profile,
      page: () => ProfielUpdate(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: setting,
      page: () => const Setting(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: faq,
      page: () => const FAQ(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: subscription,
      page: () => SubscriptionPlan(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: webview,
      page: () => WebView(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: blocked,
      page: () => const BlockedUsers(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: reported,
      page: () => const ReportUserList(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: chatbot,
      page: () => Chatbot(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: plandetail,
      page: () => Subscriptiondetail(),
      transition: Transition.native,
      transitionDuration: const Duration(milliseconds: 200),
    ),
  ];
}
