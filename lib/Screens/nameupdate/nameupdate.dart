import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/nameupdate/nameupdatecontroller.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/constents/images.dart';

// ignore: camel_case_types, must_be_immutable
class nameupdate extends StatelessWidget {
  nameupdate({
    super.key,
  });

  var nameupdatecontroller = Get.put(NameupdateController());

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        height: 250,
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
        child: Column(children: [
          const SizedBox(
            height: 10,
          ),
          Image.asset(
            appname,
            width: 80,
          ),
          const SizedBox(
            height: 30,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: TextFormField(
              controller: nameupdatecontroller.namecontroller,
              style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                      fontWeight: FontWeight.w300, fontSize: 14)),
              onTapOutside: (event) {
                FocusScope.of(context).unfocus();
              },
              keyboardType: TextInputType.name,
              maxLength: 10,
              decoration: InputDecoration(
                counterText: "",
                fillColor: const Color.fromARGB(20, 196, 196, 196),
                filled: false,
                hintText: 'Username',
                hintStyle:
                    const TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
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
          ),
          const SizedBox(
            height: 20,
          ),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: colorgrey),
                      ),
                      child: Center(
                        child: Text(
                          "Back",
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                              fontSize: 14),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () {
                    nameupdatecontroller.usernameupdate();
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: primarycolor,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: colorgrey),
                      ),
                      child: Center(
                        child: Text(
                          "Save",
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                              fontSize: 14),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          )
        ]),
      ),
    );
  }
}
