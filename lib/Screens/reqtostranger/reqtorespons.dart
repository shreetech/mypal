import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/networkhendler/network_hendler.dart';
import 'package:mypal/widget/navbar.dart';

class ResponstoReq extends StatelessWidget {
  final String name;
  final String pic;
  const ResponstoReq({super.key, required this.name, required this.pic});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const NavBar(),
      appBar: AppBar(
        leadingWidth: 100,
        leading: Row(
          children: [
            const SizedBox(
              width: 20,
            ),
            InkWell(
              onTap: () {
                Get.back();
              },
              child: Container(
                height: 52,
                width: 52,
                padding: const EdgeInsets.only(left: 10),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: colorgrey)),
                child: const Center(
                  child: Icon(
                    Icons.arrow_back_ios,
                    color: primarycolor,
                    size: 36,
                  ),
                ),
              ),
            ),
          ],
        ),
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                  image: DecorationImage(
                      image: NetworkImage(
                        NetworkHandler.buildImageUrl(pic),
                      ),
                      fit: BoxFit.cover),
                  shape: BoxShape.circle,
                  color: Colors.white),
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              name,
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                  color: Colors.black),
            )
          ],
        ),
      ),
      body: Container(
        color: Colors.black.withOpacity(.8),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40.0),
                child: Text(
                  "Please wait stranger not accepted your request ",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Colors.white.withOpacity(.3)),
                ),
              )
            ]),
      ),
    );
  }
}
