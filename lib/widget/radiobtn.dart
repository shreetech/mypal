// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/constents/colors.dart';

class radiobtn extends StatelessWidget {
  final VoidCallback ontab;
  final String value;
  final bool onselect;
  const radiobtn({
    super.key,
    required this.ontab,
    required this.value,
    required this.onselect,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0),
      child: InkWell(
        onTap: ontab,
        child: Container(
          height: 65,
          padding: const EdgeInsets.all(10),
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
              color: onselect ? primarycolor : Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.black38)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const SizedBox(
                    width: 15,
                  ),
                  Text(
                    value,
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: onselect ? Colors.white : Colors.black),
                  ),
                ],
              ),
              onselect
                  ? Row(
                      children: [
                        Icon(
                          Icons.check_sharp,
                          color: onselect ? Colors.white : Colors.grey,
                          size: 20,
                        ),
                        const SizedBox(
                          width: 15,
                        )
                      ],
                    )
                  : Container()
            ],
          ),
        ),
      ),
    );
  }
}
