// ignore_for_file: must_be_immutable

import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:appinio_swiper/appinio_swiper.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/matching/matching_controller.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/constents/googlead.dart';
import 'package:mypal/constents/images.dart';
import 'package:mypal/networkhendler/network_hendler.dart';
import 'package:mypal/widget/menubtn.dart';

import 'package:mypal/widget/navbar.dart';

class Matching extends StatefulWidget {
  const Matching({super.key});

  @override
  State<Matching> createState() => _MatchingState();
}

class _MatchingState extends State<Matching> {
  var matchingcontroller = Get.put(MatchingController());
  var adcontroller = Get.find<GoogleADController>();
  @override
  void initState() {
    adcontroller.initBannerAd();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => matchingcontroller.onbackpress(context),
      child: Scaffold(
        drawer: const NavBar(),
        appBar: AppBar(
          leadingWidth: 100,
          // leading: Row(
          //   children: [
          //     const SizedBox(
          //       width: 20,
          //     ),
          //     InkWell(
          //       onTap: () {},
          //       child: Container(
          //         height: 52,
          //         width: 52,
          //         padding: const EdgeInsets.all(5),
          //         decoration: BoxDecoration(
          //             borderRadius: BorderRadius.circular(15),
          //             border: Border.all(color: colorgrey)),
          //         child: const Center(
          //           child: FaIcon(
          //             FontAwesomeIcons.filter,
          //             color: primarycolor,
          //             size: 31,
          //           ),
          //         ),
          //       ),
          //     ),
          //   ],
          // ),
          title: Text(
            'Matching Friends',
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w500, fontSize: 18, color: primarycolor),
          ),
          automaticallyImplyLeading: false,
          actions: const [
            MenuBtn(),
            SizedBox(
              width: 22,
            )
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: Obx(
                () => matchingcontroller.matchinglist.isEmpty
                    ? Container()
                    : Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 25.0, vertical: 10),
                        child: Container(
                          width: MediaQuery.of(context).size.height,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            children: [
                              Container(
                                height:
                                    MediaQuery.of(context).size.height / 1.8,
                                decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(15),
                                      topLeft: Radius.circular(15)),
                                ),
                                child: AppinioSwiper(
                                  controller: matchingcontroller.cardcontroller,
                                  loop: true,
                                  cardCount: matchingcontroller.matchinglist.length, // REQUIRED
                                  cardBuilder: (BuildContext context, int index) {  // REQUIRED
                                    final match = matchingcontroller.matchinglist[index];
                                    return Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: primarycolor,
                                        image: DecorationImage(
                                          image: NetworkImage(NetworkHandler.buildImageUrl(match.profile ?? "")),
                                          fit: BoxFit.cover,
                                        ),
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                    );
                                  },
                                  onEnd: () {},

                                  isDisabled: true,

                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Text(
                                matchingcontroller
                                        .matchinglist[
                                            matchingcontroller.listint.value]
                                        .username ??
                                    "".capitalize!,
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 20,
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Text(
                                matchingcontroller
                                        .matchinglist[
                                            matchingcontroller.listint.value]
                                        .country ??
                                    "",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Obx(
                                () => AnimatedToggleSwitch.rolling(
                                  current: matchingcontroller.insert.value,
                                  values: const [1, 2, 3],
                                  onChanged: (value) {
                                    if (matchingcontroller.listint.value ==
                                        matchingcontroller
                                            .matchinglist.length) {
                                    } else {
                                      if (value == 1) {
                                        matchingcontroller.cardcontroller
                                            .swipeLeft();
                                        Fluttertoast.showToast(
                                            msg: 'Rejected  successfully',
                                            fontSize: 16,
                                            gravity: ToastGravity.CENTER);
                                        matchingcontroller.insert.value = 2;
                                      } else if (value == 3) {
                                        String id = matchingcontroller
                                            .matchinglist[matchingcontroller
                                                .listint.value]
                                            .id
                                            .toString();
                                        matchingcontroller.friendrequest(id);
                                        matchingcontroller.cardcontroller
                                            .swipeRight();
                                        matchingcontroller.insert.value = 2;
                                      }
                                    }
                                  },
                                  iconList: [
                                    Image.asset(
                                      matchnotinsert,
                                      width: 30,
                                    ),
                                    Image.asset(
                                      matchbtn,
                                      width: 30,
                                    ),
                                    Image.asset(
                                      matchinsert,
                                      width: 30,
                                    ),
                                  ],
                                  style: const ToggleStyle(
                                      backgroundColor: primarycolor,
                                      borderColor: primarycolor,
                                      indicatorColor: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
              ),
            ),
            Obx(
              () => adcontroller.isAdloaded.value
                  ? adcontroller.bannerAdWidget()
                  : Container(),
            ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}
