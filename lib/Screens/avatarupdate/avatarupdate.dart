import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/avatarupdate/avtarupdatecontroller.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/constents/images.dart';
import 'package:mypal/networkhendler/network_hendler.dart';

// ignore: must_be_immutable
class AvatarUpadte extends StatelessWidget {
  AvatarUpadte({super.key});
  var avatarupdatecontroller = Get.put(AvatarupdateController());

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height / 2,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: colorgrey)),
      child: Column(children: [
        Image.asset(
          appname,
          width: 80,
        ),
        const SizedBox(
          height: 10,
        ),
        Text(
          "Pick a profile picture",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Expanded(
            child: Obx(
          () => GridView.count(
              scrollDirection: Axis.vertical,
              crossAxisCount: 3,
              children: List.generate(avatarupdatecontroller.avatarlist.length,
                  (index) {
                return Padding(
                  padding: const EdgeInsets.all(10),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        avatarupdatecontroller.avatarupdate(
                            avatarupdatecontroller.avatarlist[index].images ??
                                "");
                      },
                      child: Image.network(NetworkHandler.buildImageUrl(
                          '${avatarupdatecontroller.avatarlist[index].images}')),
                    ),
                  ),
                );
              })),
        )),
      ]),
    );
  }
}
