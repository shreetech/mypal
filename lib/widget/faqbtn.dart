import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/constents/colors.dart';

// ignore: must_be_immutable
class FaqBtn extends StatelessWidget {
  final String question;
  final String answer;
  FaqBtn({super.key, required this.question, required this.answer});
  RxBool showmore = false.obs;

  @override
  Widget build(BuildContext context) {
    return Obx(() => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
          child: InkWell(
            onTap: () {
              showmore.value = !showmore.value;
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        question,
                        maxLines: 2,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        showmore.value = !showmore.value;
                      },
                      child: Icon(
                        showmore.value
                            ? Icons.arrow_circle_up
                            : Icons.arrow_drop_down_circle_outlined,
                        size: 20,
                      ),
                    )
                  ],
                ),
                showmore.value
                    ? Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Column(
                          children: [
                            const SizedBox(
                              height: 30,
                            ),
                            Text(
                              answer,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                              textAlign: TextAlign.justify,
                            )
                          ],
                        ),
                      )
                    : Container(),
                const SizedBox(
                  height: 20,
                ),
                const Divider(
                  color: colorgrey,
                )
              ],
            ),
          ),
        ));
  }
}
