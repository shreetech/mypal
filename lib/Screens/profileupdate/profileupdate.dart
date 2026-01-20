// ignore_for_file: must_be_immutable

import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/profileupdate/profilecontroller.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/networkhendler/network_hendler.dart';

import 'package:mypal/widget/nametextfild.dart';
import 'package:mypal/widget/radiobtn.dart';

class ProfielUpdate extends StatelessWidget {
  ProfielUpdate({super.key});
  var profilecontroller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Obx(
            () =>
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SizedBox(
                height: 50,
              ),
              Align(
                alignment: Alignment.center,
                child: SizedBox(
                  width: 150,
                  height: 150,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      profilecontroller.mypic.value == ''
                          ? Container(
                              height: 100,
                              width: 100,
                              decoration: BoxDecoration(
                                  border: Border.all(color: colorgrey),
                                  borderRadius: BorderRadius.circular(15)),
                            )
                          : Container(
                              height: 100,
                              width: 100,
                              decoration: BoxDecoration(
                                  image: DecorationImage(
                                      image: NetworkImage(
                                          NetworkHandler.buildImageUrl(
                                              '${profilecontroller.mypic}')),
                                      fit: BoxFit.cover),
                                  borderRadius: BorderRadius.circular(15)),
                            ),
                      Positioned(
                        bottom: 15,
                        right: 15,
                        child: InkWell(
                          onTap: () {
                            Get.dialog(Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20.0, vertical: 20),
                              child: Container(
                                width: MediaQuery.of(context).size.width,
                                height: MediaQuery.of(context).size.height,
                                color: Colors.white,
                                child: GridView.count(
                                    crossAxisCount: 3,
                                    children: List.generate(
                                        profilecontroller.avatarlist.length,
                                        (index) {
                                      return Padding(
                                        padding: const EdgeInsets.all(10),
                                        child: Material(
                                          color: Colors.transparent,
                                          child: InkWell(
                                            onTap: () {
                                              profilecontroller.mypic.value =
                                                  profilecontroller
                                                          .avatarlist[index]
                                                          .images ??
                                                      "";
                                              Get.back();
                                            },
                                            child: Image.network(
                                                NetworkHandler.buildImageUrl(
                                                    '${profilecontroller.avatarlist[index].images}')),
                                          ),
                                        ),
                                      );
                                    })),
                              ),
                            ));
                          },
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                                color: primarycolor,
                                borderRadius: BorderRadius.circular(5)),
                            child: const Center(
                              child: Icon(
                                Icons.camera_alt,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              nametextfiled(
                controller: profilecontroller.namecontroller,
              ),
              const SizedBox(
                height: 25,
              ),
              Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Obx(
                    () => InkWell(
                      onTap: () {
                        showCountryPicker(
                            context: context,
                            showPhoneCode: false,
                            showSearch: true,
                            onSelect: (value) {
                              profilecontroller.country.value = value.name;
                            });
                      },
                      child: Container(
                        height: 65,
                        padding: const EdgeInsets.all(10),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: Colors.black38)),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            profilecontroller.country.value,
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500, fontSize: 18),
                          ),
                        ),
                      ),
                    ),
                  )),
              const SizedBox(
                height: 30,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30.0),
                child: Text(
                  "I am a",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500, fontSize: 18),
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              radiobtn(
                onselect:
                    profilecontroller.gender.value == 'Woman' ? true : false,
                ontab: () {
                  profilecontroller.gender.value = 'Woman';
                },
                value: 'Famale',
              ),
              const SizedBox(
                height: 15,
              ),
              radiobtn(
                onselect:
                    profilecontroller.gender.value == 'Man' ? true : false,
                ontab: () {
                  profilecontroller.gender.value = 'Man';
                },
                value: 'Male',
              ),
              const SizedBox(
                height: 15,
              ),
              radiobtn(
                onselect: profilecontroller.gender.value == 'Transgender'
                    ? true
                    : false,
                ontab: () {
                  profilecontroller.gender.value = 'Transgender';
                },
                value: 'Transgender',
              ),
            ]),
          ),
        ),
      ),
      bottomSheet: InkWell(
        onTap: () {
          profilecontroller.register();
        },
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: 60,
          color: primarycolor,
          child: Center(
            child: Text(
              'Confirm',
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
