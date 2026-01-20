import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/subscription/subscriptioncontroller.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/widget/plancard.dart';

// ignore: must_be_immutable
class SubscriptionPlan extends StatelessWidget {
  SubscriptionPlan({super.key});
  var subscriptioncontroller = Get.put(SubscripitionController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          'Subscription',
          style: GoogleFonts.poppins(
              fontWeight: FontWeight.w900, fontSize: 18, color: primarycolor),
        ),
      ),
      body: SafeArea(
          child: Column(
        children: [
          const SizedBox(
            height: 10,
          ),
          Expanded(
            child: Obx(() => SingleChildScrollView(
                  child: Column(
                    children: List.generate(
                        subscriptioncontroller.planlist.length,
                        (index) => InkWell(
                              onTap: () {
                                subscriptioncontroller.planindex.value = index;
                                subscriptioncontroller.makepayment(
                                    subscriptioncontroller
                                            .planlist[index].amount ??
                                        0);
                              },
                              child: PlanCard(
                                  planList:
                                      subscriptioncontroller.planlist[index]),
                            )),
                  ),
                )),
          ),
        ],
      )),
    );
  }
}
