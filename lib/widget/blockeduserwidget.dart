// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/networkhendler/network_hendler.dart';

class blockeduserswidget extends StatelessWidget {
  final VoidCallback ontab;
  final String name;
  final String profilepic;

  const blockeduserswidget({
    super.key,
    required this.ontab,
    required this.name,
    required this.profilepic,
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
            children: [
              CircleAvatar(
                backgroundImage:
                    NetworkImage(NetworkHandler.buildImageUrl(profilepic)),
              ),
              const SizedBox(
                width: 10,
              ),
              Text(
                name.capitalize!,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
