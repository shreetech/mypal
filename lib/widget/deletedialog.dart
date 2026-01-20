import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/home/homecontroller.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/constents/images.dart';
import 'package:mypal/networkhendler/network_hendler.dart';
import 'package:mypal/widget/buttomsheet.dart';

// ignore: camel_case_types
class deletedialog extends StatefulWidget {
  const deletedialog({
    super.key,
  });

  @override
  State<deletedialog> createState() => _deletedialogState();
}

// ignore: camel_case_types
class _deletedialogState extends State<deletedialog> {
  var random = Random();
  TextEditingController numbercontroller = TextEditingController();
  RxInt numbershow = 12.obs;
  RxBool numberok = false.obs;
  RxBool readonly = false.obs;
  int min = 1000;
  int max = 9999;
  var homecontroller = Get.find<HomeController>();

  @override
  void initState() {
    numbershow.value = (min + random.nextInt(max - min));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsetsDirectional.all(15),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
        child: Obx(
          () => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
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
              Text(
                "Delete account",
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600, fontSize: 16),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                "If you delete your account, your billing history,chat room, and friends lists will disappear and you will not be able to recover it",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w300,
                  fontSize: 14,
                ),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(
                height: 20,
              ),
              Text("${numbershow.value}",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: primarycolor,
                  )),
              SizedBox(
                width: 100,
                height: 25,
                child: TextFormField(
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: primarycolor,
                  ),
                  readOnly: readonly.value,
                  controller: numbercontroller,
                  onChanged: (value) {
                    if (value.length == 4) {
                      if (numbershow.value == int.parse(value)) {
                        numberok(true);
                        readonly(true);
                      } else {
                        Fluttertoast.showToast(
                            msg: "please enter valid number",
                            timeInSecForIosWeb: 2);
                        numbercontroller.text = "";
                        numberok(false);
                      }
                    }
                  },
                  onTapOutside: (event) {
                    FocusScope.of(context).unfocus();
                  },
                  maxLength: 4,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(counterText: ""),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  Expanded(
                    child: buttomsheettext(
                      bgcolor: primarycolor,
                      textcolor: Colors.white,
                      text: 'CANCEL',
                      ontab: () {
                        Get.back();
                      },
                    ),
                  ),
                  Expanded(
                    child: buttomsheettext(
                      bgcolor: numberok.value ? primarycolor : Colors.black,
                      textcolor: Colors.white,
                      text: 'CONFIRM',
                      ontab: () async {
                        if (numberok.value) {
                          var result = await NetworkHandler.delete(
                              'deleteMyAccount/${homecontroller.loginuser.value.id}');
                          if (result['success']) {
                            if (Platform.isAndroid) {
                              SystemNavigator.pop();
                            } else if (Platform.isIOS) {
                              exit(0);
                            }
                          } else {}
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ));
  }
}
