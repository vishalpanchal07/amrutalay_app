import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../controller/timer_controller.dart';
import '../../controller/visit_conrtroller.dart';
import '../dashboard/dashbaord_screen.dart';

class today_LeadFollowUp extends StatefulWidget {
  const today_LeadFollowUp({super.key});

  @override
  State<today_LeadFollowUp> createState() => _today_LeadFollowUpState();
}

class _today_LeadFollowUpState extends State<today_LeadFollowUp> {
  VisitController _visitController = Get.put(VisitController());
  TimerController timerController = Get.find<TimerController>();

  DateTime? _selected;
  bool order = false;
  var IsNoOrder = 0;

  @override
  void initState() {
    super.initState();

    _selected = DateTime.now();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _visitController.getVisitMonthListData(
          _selected!.month.toString(), _selected!.year.toString(), "today");
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentMonthYear =
        DateFormat.MMM().format(_selected ?? DateTime.now()) +
            '/' +
            DateFormat('yyyy').format(_selected ?? DateTime.now());

    return WillPopScope(
      onWillPop: () async {
        Get.offAll(DashBoardScreen());

        return false;
      },
      child: Scaffold(
          backgroundColor: AppColors.grey1,
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            centerTitle: true,
            automaticallyImplyLeading: false,
            backgroundColor: AppColors.appColor,
            shadowColor: Colors.transparent,
            iconTheme: IconThemeData(color: Colors.white),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            title: Text(
              "Today's Visit Follow Up",
              style: TextStyle(
                  fontFamily: "roboto",
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                  fontSize: Get.width / AppFontsSize.appHeaderTextSize),
            ),
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios),
              onPressed: () {
                Get.offAll(DashBoardScreen());
              },
            ),
          ),
          body: Stack(
            children: [
              Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      _showMonthYear(context: context);
                    },
                    child: Container(
                      margin: EdgeInsets.all(Get.width / 25),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Icon(
                                Icons.arrow_back_ios,
                                color: AppColors.appColor,
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    Text(
                                      '${currentMonthYear}',
                                      style: TextStyle(
                                        fontFamily: "roboto",
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.appColor,
                                        fontSize: Get.width /
                                            AppFontsSize.appHeaderTextSize,
                                      ),
                                    ),
                                  ],
                                  mainAxisAlignment: MainAxisAlignment.center,
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: AppColors.appColor,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Obx(() {
                      if (_visitController.isLoading.value) {
                        return displayLoader();
                      } else {
                        if (_visitController.getVisitMonthModel.isEmpty) {
                          return Center(
                              child: Text(
                                  'No visit data found for\nthis selected month ',
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontSize: Get.width /
                                        AppFontsSize.appRegularTextSize,
                                    fontFamily: "roboto",
                                  )));
                        } else {
                          return Scrollbar(
                            thickness: 6,
                            thumbVisibility: true,
                            interactive: true,
                            trackVisibility: true,
                            radius: Radius.circular(10),
                            child: ListView.builder(
                              itemCount:
                              _visitController.getVisitMonthModel.length,
                              itemBuilder: (context, index) {
                                final visitList =
                                _visitController.getVisitMonthModel[index];

                                return Column(
                                  children: visitList.data!.map((visitList) {
                                    return Card(
                                      margin: EdgeInsets.all(Get.width / 25),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                            Get.width / 20),
                                      ),
                                      elevation: 2,
                                      child: Container(
                                        child: Column(
                                          children: [
                                            Container(
                                              padding: EdgeInsets.all(
                                                  Get.width / 20),
                                              child: Column(
                                                children: [
                                                  Row(
                                                    children: [
                                                      Container(
                                                        child: Text(
                                                          "Employee Name :",
                                                          maxLines: 1,
                                                          overflow:
                                                          TextOverflow.ellipsis,
                                                          style: TextStyle(
                                                              letterSpacing: 1.0,
                                                              fontSize: MediaQuery
                                                                  .sizeOf(
                                                                  context)
                                                                  .width /
                                                                  AppFontsSize
                                                                      .appRegularTextSize,
                                                              fontFamily: "Plus",
                                                              color: AppColors.black,
                                                              fontWeight:
                                                              FontWeight.bold),
                                                        ),
                                                        width:
                                                        MediaQuery.sizeOf(context)
                                                            .width /
                                                            2.3,
                                                      ),
                                                      Flexible(
                                                        child: Container(
                                                          width:
                                                          MediaQuery.sizeOf(context)
                                                              .width /
                                                              2.3,
                                                          child: Text(
                                                            "${visitList.userName.toString()}",
                                                            maxLines: 5,
                                                            overflow:
                                                            TextOverflow.ellipsis,
                                                            style: TextStyle(
                                                                fontSize: MediaQuery
                                                                    .sizeOf(
                                                                    context)
                                                                    .width /
                                                                    AppFontsSize
                                                                        .appRegularTextSize,
                                                                fontFamily: "Plus",
                                                                letterSpacing: 1.0,
                                                                color: AppColors.black,
                                                                fontWeight:
                                                                FontWeight.normal),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  // Text("Employee Name : ${visitList.userName}",
                                                  //     style: TextStyle(
                                                  //       color: AppColors
                                                  //           .black,
                                                  //       fontWeight:
                                                  //       FontWeight
                                                  //           .bold,
                                                  //       fontSize: Get
                                                  //           .width /
                                                  //           AppFontsSize
                                                  //               .appRegularTextSize,
                                                  //       fontFamily:
                                                  //       "roboto",
                                                  //     )
                                                  // ),
                                                  Divider(),
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                            '${visitList.companyName}',
                                                            style: TextStyle(
                                                              color: AppColors
                                                                  .black,
                                                              fontWeight:
                                                              FontWeight
                                                                  .bold,
                                                              fontSize: Get
                                                                  .width /
                                                                  AppFontsSize
                                                                      .appRegularTextSize,
                                                              fontFamily:
                                                              "roboto",
                                                            )),
                                                      ),
                                                      Container(
                                                        height: Get.width / 10,
                                                        width: Get.width / 3,
                                                        decoration:
                                                        BoxDecoration(
                                                          color: AppColors
                                                              .appColor,
                                                          borderRadius:
                                                          BorderRadius
                                                              .circular(
                                                              Get.width /
                                                                  45),
                                                        ),
                                                        child: TextButton(
                                                          onPressed: () async {
                                                            // Get.to(FollowUpVisit(
                                                            //     visitID: visitList
                                                            //         .visitID
                                                            //         .toString()));
                                                          },
                                                          child: Text(
                                                            "Follow-up",
                                                            style: TextStyle(
                                                              color: AppColors
                                                                  .white,
                                                              fontFamily:
                                                              "roboto",
                                                            ),
                                                          ),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    height: Get.width / 48,
                                                  ),
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                            '${visitList.visitType}',
                                                            style: TextStyle(
                                                              color: AppColors
                                                                  .appColor,
                                                              fontSize: Get
                                                                  .width /
                                                                  AppFontsSize
                                                                      .appRegularTextSize,
                                                              fontFamily:
                                                              "roboto",
                                                            )),
                                                      ),
                                                    ],
                                                  ),
                                                  // SizedBox(
                                                  //   height: Get.width / 28,
                                                  // ),
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                            '${visitList.visitDetails}',
                                                            style: TextStyle(
                                                              color: AppColors
                                                                  .grey,
                                                              fontSize: Get
                                                                  .width /
                                                                  AppFontsSize
                                                                      .appRegularTextSize,
                                                              fontWeight:
                                                              FontWeight
                                                                  .bold,
                                                              fontFamily:
                                                              "roboto",
                                                            )),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Divider(
                                              height: Get.width / 35,
                                              color: AppColors.grey,
                                              thickness: 0.2,
                                            ),
                                            Container(
                                              padding: EdgeInsets.all(
                                                  Get.width / 55),
                                              child: Row(
                                                children: [
                                                  Image.asset(
                                                    'assets/images/in_time.png',
                                                    width: Get.width / 15,
                                                    height: Get.width / 15,
                                                  ),
                                                  Expanded(
                                                    child: Text(
                                                        '${visitList.startDate}',
                                                        style: TextStyle(
                                                          color: AppColors.grey,
                                                          fontSize: Get.width /
                                                              AppFontsSize
                                                                  .appSmallTextSize3,
                                                          fontFamily: "roboto",
                                                          fontWeight:
                                                          FontWeight.bold,
                                                        )),
                                                  ),
                                                  Visibility(
                                                      visible:
                                                      visitList.endDate !=
                                                          "",
                                                      child: Image.asset(
                                                        'assets/images/out_time.png',
                                                        width: Get.width / 15,
                                                        height: Get.width / 15,
                                                      )),
                                                  // Visibility(
                                                  //     visible:
                                                  //         visitList.endDate ==
                                                  //             "",
                                                  //     child: Container(
                                                  //       height: Get.width / 10,
                                                  //       width: Get.width / 4,
                                                  //       decoration:
                                                  //           BoxDecoration(
                                                  //         color:
                                                  //             AppColors.orange,
                                                  //         borderRadius:
                                                  //             BorderRadius
                                                  //                 .circular(
                                                  //                     Get.width /
                                                  //                         45),
                                                  //       ),
                                                  //       child: TextButton(
                                                  //         onPressed:
                                                  //             () async {},
                                                  //         child: Text(
                                                  //           "End Visit",
                                                  //           style: TextStyle(
                                                  //             color: AppColors
                                                  //                 .white,
                                                  //             fontFamily:
                                                  //                 "roboto",
                                                  //           ),
                                                  //         ),
                                                  //       ),
                                                  //     )),
                                                  Visibility(
                                                    visible:
                                                    visitList.endDate != "",
                                                    child: Expanded(
                                                      child: Text(
                                                          '${visitList.endDate}',
                                                          style: TextStyle(
                                                            color:
                                                            AppColors.grey,
                                                            fontSize: Get
                                                                .width /
                                                                AppFontsSize
                                                                    .appSmallTextSize3,
                                                            fontFamily:
                                                            "roboto",
                                                            fontWeight:
                                                            FontWeight.bold,
                                                          )),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                );
                              },
                            ),
                          );
                        }
                      }
                    }),
                  ),
                  SizedBox(height: Get.width / 6),
                ],
              ),
            ],
          )),
    );
  }

  Future<void> _showMonthYear({
    required BuildContext context,
  }) async {
    final selected = await showMonthPicker(
      context: context,
      initialDate: _selected ?? DateTime.now(),
      firstDate: DateTime(2019),
      lastDate: DateTime(2030),
    );
    if (selected != null) {
      final selectedMonth = selected.month;
      final selectedYear = selected.year;

      setState(() {
        _selected = selected;
        _visitController.getVisitMonthListData(
            selectedMonth.toString(), selectedYear.toString(), "today");
      });
    }
  }
}
