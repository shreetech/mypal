// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/chatscreen/chatcontroller.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/constents/images.dart';
import 'package:mypal/constents/needfuncations.dart';
import 'package:mypal/constents/string.dart';

// ignore: must_be_immutable
class ReportDialog extends StatelessWidget {
  ReportDialog({
    super.key,
  });

  var chatcontroller = Get.find<ChatController>();
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(
          height: 10,
        ),
        Image.asset(
          appname,
          width: 80,
        ),
        const SizedBox(
          height: 10,
        ),
        SingleChildScrollView(
          child: Column(
            children: List.generate(
              reportvale.length,
              (index) => Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15),
                child: InkWell(
                  splashColor: Colors.red,
                  onTap: () {
                    Needfuncations.reportuser(
                        chatcontroller.homecontroller.loginuser.value.id
                            .toString(),
                        chatcontroller.chatuser.value.id.toString(),
                        reportvale[index]);
                    Get.back();
                  },
                  child: Row(
                    children: [
                      const Icon(
                        Icons.circle,
                        size: 10,
                        color: primarycolor,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Text(
                        reportvale[index],
                        maxLines: null,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 20,
        )
      ],
    );
  }
}
