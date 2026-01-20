// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class bottomsheet extends StatelessWidget {
  final Widget widget;
  const bottomsheet({
    super.key,
    required this.widget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height / 2.5,
      color: Colors.transparent,
      padding: const EdgeInsets.only(top: 30),
      child: Container(
        decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25), topRight: Radius.circular(25))),
        child: Container(
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.only(left: 20),
            child: widget),
      ),
    );
  }
}

class buttomsheettext extends StatelessWidget {
  final String text;
  final VoidCallback ontab;
  final Color bgcolor;
  final Color textcolor;
  const buttomsheettext({
    super.key,
    required this.text,
    required this.ontab,
    required this.bgcolor,
    required this.textcolor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontab,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: 50,
          color: bgcolor,
          child: Center(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w700, fontSize: 14, color: textcolor),
            ),
          ),
        ),
      ),
    );
  }
}
