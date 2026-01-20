import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypal/Screens/reportuserlist/reportusercontroller.dart';
import 'package:mypal/Screens/reportuserlist/reportusermodel.dart';
import 'package:mypal/constents/colors.dart';
import 'package:mypal/constents/googlead.dart';
import 'package:mypal/model/usermodel.dart';
import 'package:mypal/networkhendler/network_hendler.dart';
import 'package:mypal/widget/reportuserwidget.dart';

class ReportUserList extends StatefulWidget {
  const ReportUserList({super.key});

  @override
  State<ReportUserList> createState() => _ReportUserListState();
}

class _ReportUserListState extends State<ReportUserList> {
  var reportcontroller = Get.put(ReportuserController());
  var adcontroller = Get.find<GoogleADController>();
  @override
  void initState() {
    adcontroller.initBannerAd();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              child: const Center(
                child: Icon(
                  Icons.arrow_back_ios,
                  color: primarycolor,
                  size: 36,
                ),
              ),
            ),
          ],
        ),
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          "Report Friends",
          style: GoogleFonts.poppins(
              fontWeight: FontWeight.w500, fontSize: 20, color: primarycolor),
        ),
      ),
      body: Column(children: [
        const SizedBox(
          height: 25,
        ),
        Expanded(
          child: Obx(
            () => SingleChildScrollView(
              child: Column(
                children: List.generate(
                    reportcontroller.reportlist.length,
                    (index) => listreportuser(
                          reportuserdata: reportcontroller.reportlist[index],
                        )),
              ),
            ),
          ),
        ),
        Obx(
          () => adcontroller.isAdloaded.value
              ? adcontroller.bannerAdWidget()
              : Container(),
        ),
        const SizedBox(
          height: 10,
        ),
      ]),
    );
  }
}

// ignore: camel_case_types
class listreportuser extends StatefulWidget {
  final ReportList reportuserdata;

  const listreportuser({
    super.key,
    required this.reportuserdata,
  });

  @override
  State<listreportuser> createState() => _listreportuserState();
}

// ignore: camel_case_types
class _listreportuserState extends State<listreportuser> {
  Rx<Data> frienddata = Data().obs;
  RxBool isloading = false.obs;
  @override
  void initState() {
    getfrienddetailes();
    super.initState();
  }

  getfrienddetailes() async {
    isloading(true);

    String fId = widget.reportuserdata.fId ?? "";
    var result = await NetworkHandler.get('id_to_getMyDetail/$fId');
    if (result['success']) {
      UserModel userModel = UserModel.fromJson(result);
      frienddata.value = userModel.data!;
      isloading(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => isloading.value
          ? Container()
          : Reportuserwidget(
              ontab: () {},
              name: frienddata.value.username ?? "",
              profilepic: frienddata.value.profile ?? "",
              report: '${widget.reportuserdata.report}',
            ),
    );
  }
}
