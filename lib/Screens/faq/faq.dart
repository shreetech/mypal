import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/constents/googlead.dart';
import 'package:mypal/constents/string.dart';

import 'package:mypal/widget/FaqBtn.dart';

class FAQ extends StatefulWidget {
  const FAQ({super.key});

  @override
  State<FAQ> createState() => _FAQState();
}

class _FAQState extends State<FAQ> {
  var adcontroller = Get.find<GoogleADController>();

  @override
  void initState() {
    adcontroller.initBannerAd();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Text(
            "FAQ",
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w700, fontSize: 20, color: primarycolor),
          ),
        ),
        actions: [
          InkWell(
            onTap: () {
              Get.back();
            },
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Center(
                child: Icon(
                  Icons.close,
                  color: primarycolor,
                  size: 35,
                ),
              ),
            ),
          ),
          const SizedBox(
            width: 20,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 30,
            ),
            SingleChildScrollView(
              child: Column(
                children: List.generate(
                    faqlist.length,
                    (index) => FaqBtn(
                        question: faqlist[index]['q'].toString(),
                        answer: faqlist[index]['a'].toString())),
              ),
            )
          ],
        ),
      ),
      bottomSheet: adcontroller.isAdloaded.value
          ? adcontroller.bannerAdWidget()
          : Container(),
    );
  }
}
