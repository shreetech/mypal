// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/networkhendler/network_hendler.dart';

class userslist extends StatelessWidget {
  final VoidCallback ontab;
  final String name;
  final String profilepic;
  final String? lastmsg;
  final DateTime time;
  final String active;

  const userslist({
    super.key,
    required this.ontab,
    this.lastmsg,
    required this.name,
    required this.profilepic,
    required this.time,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
            border: Border.all(color: colorgrey),
            borderRadius: BorderRadius.circular(20)),
        child: InkWell(
          onTap: ontab,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage:
                        NetworkImage(NetworkHandler.buildImageUrl(profilepic)),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Column(
                    children: [
                      Text(
                        name.capitalize!,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                      lastmsg == null
                          ? Container()
                          : Text(
                              lastmsg ?? "",
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w400, fontSize: 12),
                            )
                    ],
                  )
                ],
              ),
              active == '1'
                  ? Row(
                      children: [
                        Text(
                          "Online",
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                              color: Colors.green),
                        ),
                        const SizedBox(
                          width: 20,
                        )
                      ],
                    )
                  : Center(
                      child: Text(
                        DateFormat('dd:mm yyy HH:mm ').format(time.toLocal()),
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w400,
                            color: Colors.grey,
                            fontSize: 12),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
