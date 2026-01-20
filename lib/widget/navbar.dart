import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/avatarupdate/avatarupdate.dart';
import 'package:mypal/Screens/home/homecontroller.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/constents/googlead.dart';
import 'package:mypal/networkhendler/network_hendler.dart';
import 'package:mypal/routers/app_routers.dart';
import 'package:mypal/Screens/nameupdate/nameupdate.dart';

// ignore: must_be_immutable
class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  var homecontroller = Get.find<HomeController>();
  var adcontroller = Get.find<GoogleADController>();
  @override
  void initState() {
    adcontroller.initBannerAd();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => SizedBox(
          width: MediaQuery.of(context).size.width / 1.2,
          child: Scaffold(
            body: SingleChildScrollView(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 50,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 21.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                width: 70,
                                height: 70,
                                child: Stack(
                                  children: [
                                    Container(
                                      width: 61.64,
                                      height: 61.64,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(25),
                                        image: DecorationImage(
                                            image: NetworkImage(
                                              NetworkHandler.buildImageUrl(
                                                  '${homecontroller.loginuser.value.profile}'),
                                            ),
                                            fit: BoxFit.cover),
                                      ),
                                    ),
                                    Positioned(
                                        bottom: 5,
                                        right: 5,
                                        child: InkWell(
                                          onTap: () {
                                            Get.dialog(
                                                barrierDismissible: false,
                                                Dialog(
                                                  child: AvatarUpadte(),
                                                ));
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(2),
                                            decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                            ),
                                            child: const Icon(
                                              Icons.camera_alt,
                                              color: primarycolor,
                                              size: 20,
                                            ),
                                          ),
                                        ))
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${homecontroller.loginuser.value.username}"
                                        .capitalize!,
                                    style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 18),
                                  ),
                                  const SizedBox(
                                    height: 13,
                                  ),
                                  adcontroller.inPlan.value
                                      ? InkWell(
                                          onTap: () {
                                            Get.toNamed(AppRoutet.plandetail);
                                          },
                                          child: Container(
                                            height: 20,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 5),
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                border: Border.all(
                                                    color: Theme.of(context)
                                                                .brightness ==
                                                            Brightness.dark
                                                        ? Colors.white
                                                        : primarycolor)),
                                            child: Center(
                                                child: Text(
                                              adcontroller.plandetails[0]
                                                      .planName ??
                                                  "",
                                              style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 8),
                                            )),
                                          ),
                                        )
                                      : Row(
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.all(3),
                                              decoration: BoxDecoration(
                                                color: Theme.of(context)
                                                            .brightness ==
                                                        Brightness.dark
                                                    ? Colors.white
                                                    : colorgrey,
                                                shape: BoxShape.circle,
                                              ),
                                              child: const Icon(
                                                FontAwesomeIcons
                                                    .indianRupeeSign,
                                                color: Colors.black,
                                                size: 10,
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 2,
                                            ),
                                            Text(
                                              "0",
                                              style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 8),
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            InkWell(
                                              onTap: () {
                                                Get.toNamed(
                                                    AppRoutet.subscription);
                                              },
                                              child: Container(
                                                height: 20,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 5),
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                    border: Border.all(
                                                        color: Theme.of(context)
                                                                    .brightness ==
                                                                Brightness.dark
                                                            ? Colors.white
                                                            : primarycolor)),
                                                child: Center(
                                                    child: Text(
                                                  "Subscription",
                                                  style: GoogleFonts.poppins(
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 8),
                                                )),
                                              ),
                                            )
                                          ],
                                        )
                                ],
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  Get.dialog(
                                      barrierDismissible: false,
                                      Dialog(
                                        child: nameupdate(),
                                      ));
                                },
                                child: Container(
                                  width: 52,
                                  height: 52,
                                  decoration: BoxDecoration(
                                      border: Border.all(color: colorgrey),
                                      borderRadius: BorderRadius.circular(15)),
                                  child: const Center(
                                    child: Icon(
                                      Icons.edit,
                                      color: primarycolor,
                                      size: 30,
                                    ),
                                  ),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                    const Divider(
                      thickness: 3,
                      color: colorgrey,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    navbartext(
                      text: "Home",
                      iconData: FontAwesomeIcons.house,
                      ontab: () {
                        Get.toNamed(AppRoutet.homescreen);
                      },
                    ),
                    navbartext(
                      iconData: FontAwesomeIcons.binoculars,
                      text: "Find friends",
                      ontab: () {
                        Get.toNamed(AppRoutet.findfriend);
                      },
                    ),
                    navbartext(
                      iconData: FontAwesomeIcons.peopleGroup,
                      text: "Friend list",
                      ontab: () {
                        Get.toNamed(AppRoutet.friendlist);
                      },
                    ),
                    homecontroller.adcontroller.isAdloaded.value
                        ? homecontroller.adcontroller.bannerAdWidget()
                        : Container(),
                    navbartext(
                      iconData: FontAwesomeIcons.handsPraying,
                      text: "Matching Friend",
                      ontab: () {
                        if (adcontroller.inPlan.value) {
                          Get.toNamed(AppRoutet.matching);
                        } else {
                          Fluttertoast.showToast(
                              msg: 'This premium feature please subscribe ',
                              fontSize: 16,
                              gravity: ToastGravity.CENTER);
                        }
                      },
                    ),
                    navbartext(
                      iconData: Icons.settings,
                      text: "Settings",
                      ontab: () {
                        Get.toNamed(AppRoutet.setting);
                      },
                    ),
                    navbartext(
                      iconData: FontAwesomeIcons.question,
                      text: "FAQ  ",
                      ontab: () {
                        Get.toNamed(AppRoutet.faq);
                      },
                    ),
                    navbartext(
                        text: "Help",
                        ontab: () {
                          Get.toNamed(AppRoutet.chatbot);
                        },
                        iconData: Icons.call)
                  ]),
            ),
            bottomSheet: Container(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.black
                  : Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20.0, vertical: 10),
                    child: Text(
                      'Version 1.0',
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}

// ignore: camel_case_types
class navbartext extends StatelessWidget {
  final String text;
  final VoidCallback ontab;
  final IconData iconData;

  const navbartext({
    super.key,
    required this.text,
    required this.ontab,
    required this.iconData,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 35.0, vertical: 18),
      child: InkWell(
        onTap: ontab,
        child: Row(
          children: [
            Icon(
              iconData,
              size: 15,
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              text,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w400,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
