import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/subscription/planmodel.dart';
import 'package:mypal/constents/needfuncations.dart';

class PlanCard extends StatelessWidget {
  final PlanList planList;
  const PlanCard({super.key, required this.planList});

  @override
  Widget build(BuildContext context) {
    Color cardcolor = planList.planName == "1 Days"
        ? Colors.blue
        : planList.planName == "7 Days"
            ? Colors.yellow
            : Colors.green;
    IconData icon = planList.planName == "1 Days"
        ? FontAwesomeIcons.solidLightbulb
        : planList.planName == "7 Days"
            ? FontAwesomeIcons.crown
            : Icons.star;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
      child: Container(
          width: MediaQuery.of(context).size.width,
          height: 250,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              Container(
                  width: MediaQuery.of(context).size.width / 3,
                  height: MediaQuery.of(context).size.height,
                  decoration: BoxDecoration(
                    color: cardcolor.withOpacity(.9),
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(15),
                        bottomLeft: Radius.circular(15)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        icon,
                        size: 50,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        planList.planName ?? "",
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500, fontSize: 15),
                      ),
                    ],
                  )),
              Expanded(
                child: Container(
                    height: MediaQuery.of(context).size.height,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [
                        cardcolor.withOpacity(.7),
                        cardcolor.withOpacity(.8),
                        cardcolor.withOpacity(.8),
                        cardcolor.withOpacity(.7),
                      ]),
                      borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(15),
                          bottomRight: Radius.circular(15)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Needfuncations.rupee,
                                size: 25,
                              ),
                              Text(
                                " ${planList.amount} ",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 20,
                                ),
                              ),
                              Text(
                                "/${planList.validity}",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15,
                                ),
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            planList.description ?? "",
                            style: GoogleFonts.poppins(
                                fontSize: 15, fontWeight: FontWeight.w400),
                          )
                        ],
                      ),
                    )),
              ),
            ],
          )),
    );
  }
}
