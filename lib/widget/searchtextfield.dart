// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/findfriends/findfriendscontroller.dart';
import 'package:mypal/constents/colors.dart';

class Searchtextfield extends StatelessWidget {
  final TextEditingController controller;
  final FindFriendController findFriendController;
  final String hittext;
  final double paddingsiz;
  final TextInputType inputType;

  final IconData icon;
  const Searchtextfield({
    super.key,
    required this.controller,
    required this.hittext,
    required this.inputType,
    required this.icon,
    required this.paddingsiz,
    required this.findFriendController,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: paddingsiz),
      child: TextFormField(
        onChanged: (value) {
          findFriendController.seaechfriend();
        },
        style: GoogleFonts.poppins(
            textStyle:
                const TextStyle(fontWeight: FontWeight.w300, fontSize: 14)),
        onTapOutside: (event) {
          FocusScope.of(context).unfocus();
        },
        controller: controller,
        keyboardType: inputType,
        decoration: InputDecoration(
          fillColor: const Color.fromARGB(20, 196, 196, 196),
          filled: false,
          hintText: hittext,
          hintStyle: const TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
          prefixIcon: InkWell(
            onTap: () {},
            child: Icon(
              icon,
              color: colorgrey,
              size: 24,
              weight: 24,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              width: 0,
            ),
            borderRadius: BorderRadius.circular(10.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              width: 0,
            ),
            borderRadius: BorderRadius.circular(10.0),
          ),
        ),
      ),
    );
  }
}
