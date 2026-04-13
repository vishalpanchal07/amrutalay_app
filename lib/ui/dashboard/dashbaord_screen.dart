import 'package:amrutalay/ui/lead/leadList_Screen.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:motion_tab_bar/MotionTabBarController.dart';
import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/custom_drawer.dart';
import '../../common/display_loader.dart';
import '../../common/utils.dart';
import '../../controller/attedance_controller.dart';
import '../../controller/dasboard_controller.dart';
import '../../controller/timer_controller.dart';
import '../../controller/visit_conrtroller.dart';
import '../treatment/treatmentList_Screen.dart';
class DashBoardScreen extends StatefulWidget {
  @override
  _DashBoardScreenState createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen>
    with TickerProviderStateMixin {
  DashBoardController _dashBoardController = Get.put(DashBoardController());

  AttendanceController _attendanceController = Get.put(AttendanceController());
  TimerController timerController = Get.find<TimerController>();
  MotionTabBarController? _motionTabBarController;
  late TabController _tabController;

  VisitController _visitController = Get.put(VisitController());
  Utils utils = Utils();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    fetchLocation();
    _tabController = TabController(length: 2, vsync: this);

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _dashBoardController.currentMonthDashBoardCall(
         // "True"
      );
    },);
    // _tabController.addListener(() {
    //   if (_tabController.indexIsChanging) {
    //     // Call API based on the selected tab index
    //     if (_tabController.index == 0) {
    //       SchedulerBinding.instance.scheduleFrameCallback((_) {
    //         _dashBoardController.currentMonthDashBoardCall(
    //             "True"
    //         );
    //       });
    //     } else if (_tabController.index == 1) {
    //       SchedulerBinding.instance.scheduleFrameCallback((_) {
    //         _dashBoardController.currentMonthDashBoardCall(
    //             "False"
    //         );
    //       });
    //     }
    //   }
    // });

    checkAndResetLastCheckInDate();
    checkAndResetLastBreakCheckInDate();
    _motionTabBarController = MotionTabBarController(
      initialIndex: 1,
      length: 5,
      vsync: this,
    );

    print("Lat1 + ${GetStorage().read('lat')}");
    print("Long1 + ${GetStorage().read('long')}");

    print("user_id + ${GetStorage().read('UserID')}");

    // SchedulerBinding.instance.scheduleFrameCallback((_) {
    //
    // });
  }

  String getTimeString() {
    final now = DateTime.now();
    final formattedTime = DateFormat.jm().format(now);
    return formattedTime;
  }

  void checkAndResetLastCheckInDate() {
    if (_attendanceController.lastCheckInDate == null ||
        !isSameDay(_attendanceController.lastCheckInDate!,
            _attendanceController.currentDate)) {
      _attendanceController.lastCheckInDate = _attendanceController.currentDate;

      if (GetStorage().read("lastClockOutDate") !=
          _attendanceController.currentDate) {
        setState(() {
          _attendanceController.clockOutTime.value = "00:00";
          _attendanceController.clockInTime.value = "00:00";
        });
      }
    }
  }

  void checkAndResetLastBreakCheckInDate() {
    if (_attendanceController.lastBreakCheckInDate == null ||
        !isSameDay(_attendanceController.lastBreakCheckInDate!,
            _attendanceController.currentDate)) {
      _attendanceController.lastBreakCheckInDate =
          _attendanceController.lastBreakCheckInDate;

      if (GetStorage().read("lastBreakClockOutDate") !=
          _attendanceController.lastBreakCheckInDate) {
        setState(() {
          _attendanceController.breakClockOutTime.value = "00:00";
          _attendanceController.breakClockInTime.value = "00:00";
        });
      }
    }
  }

  bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  Future<void> _nextFollowUpDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _dashBoardController.selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (picked != null && picked != _dashBoardController.selectedDate) {
      setState(() {
        _dashBoardController.selectedDate = picked;
        _dashBoardController.nextFollowupController.text =
            DateFormat('dd/MM/yyyy').format(_dashBoardController.selectedDate!);
      });
    }
  }

  Future<void> fetchLocation() async {
    try {
      print('Fetching location...');
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      if (position != null) {
        // Save latitude and longitude in storage.

        print("lat +${position.latitude}");
        print("long +${position.longitude}");
        GetStorage().write("lat", position.latitude);
        GetStorage().write("long", position.longitude);

        // Move to the next screen immediately after fetching the location.
        print('Location fetched. Moving to the next screen...');
      } else {
        print('Location data is null.');
      }
    } catch (e) {
      // Handle any errors that occur during location retrieval.
      print('Error fetching location: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler:TextScaler.linear( 1.0)),
      child: WillPopScope(
        onWillPop: () => utils.showExitPopup(context),
        child: Scaffold(
          backgroundColor: AppColors.grey1,
          appBar: AppBar(
            backgroundColor: AppColors.appColor,
            centerTitle: true,
            iconTheme: IconThemeData(color: Colors.white),
            title: Text(
              'Dashboard',
              style: TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: "roboto",
                  fontSize: Get.width / AppFontsSize.appHeaderTextSize),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
          ),
          drawer: CustomDrawer(),
          // bottomNavigationBar: CurvedNavigationBar(
          //   backgroundColor: Colors.transparent,
          //   index: 0,
          //   items: <Widget>[
          //     Image.asset(
          //       'assets/images/tab1.png',
          //       color: AppColors.dash_1,
          //       width: Get.width / 12,
          //       height: Get.width / 16,
          //     ),
          //     Image.asset(
          //       'assets/images/dash_1.png',
          //       color: AppColors.dash_1,
          //       width: Get.width / 12,
          //       height: Get.width / 16,
          //     ),
          //     // Image.asset(
          //     //   'assets/images/tab2.png',
          //     //   color: AppColors.dash_1,
          //     //   width: Get.width / 12,
          //     //   height: Get.width / 16,
          //     // ),
          //     // Image.asset(
          //     //   'assets/images/dash_2.png',
          //     //   color: AppColors.dash_1,
          //     //   width: Get.width / 12,
          //     //   height: Get.width / 16,
          //     // ),
          //     Image.asset(
          //       'assets/images/tab5.png',
          //       color: AppColors.dash_1,
          //       width: Get.width / 12,
          //       height: Get.width / 16,
          //     ),
          //   ],
          //   onTap: (index) {
          //     if (index == 0) {
          //       Get.offAll(() => DashBoardScreen());
          //     } else if (index == 1) {
          //       // Get.offAll(() => RequireMentScreen());
          //     }
          //     // else if (index == 2) {
          //     //   Get.offAll(() => PaymentScreen());
          //     // }
          //     // else if (index == 2) {
          //     //   Get.offAll(() => SalesScreen());
          //     // }
          //     else if (index == 2) {
          //       Get.offAll(() => SiteVisitScreen());
          //     }
          //   },
          // ),
          body: Stack(
            children: [
              Obx(() {
                if (_dashBoardController.isLoading.value) {
                  return displayLoader();
                } else {
                  if (_dashBoardController.currentMonthDashboardModel.isEmpty) {
                    return Center(child: Text('No data'));
                  } else {
                    return ListView.builder(
                      itemCount: _dashBoardController
                          .currentMonthDashboardModel.length,
                      itemBuilder: (context, index) {
                        var item = _dashBoardController.currentMonthDashboardModel[index];

                        _attendanceController.todayLead = item.data!.leads![0].todaysLead;
                        _attendanceController.over_due_followup = item.data!.leads![0].overDueLeadFollowup;
                        _attendanceController.today_followup = item.data!.leads![0].todaysLeadFollowup;
                        _attendanceController.todayPatientTreatment = item.data!.patientTreatments![0].todaysPatientTreatment;


                        return Column(
                          children: [
                            SizedBox(height: Get.height/14,),
                            Column(
                              children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: GestureDetector(
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: AppColors.white,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(
                                                      0.1),
                                                  spreadRadius: 5,
                                                  blurRadius: 7,
                                                  offset: Offset(0,
                                                      3), // changes position of shadow
                                                ),
                                              ],
                                              borderRadius:
                                              BorderRadius
                                                  .circular(
                                                  Get.width /
                                                      15),
                                            ),
                                            width: Get.width / 5.0,
                                            height: Get.width / 2.3,
                                            margin: EdgeInsets.only(
                                                left: Get.width / 28,
                                                right: Get.width / 28,
                                                bottom:
                                                Get.width / 26),
                                            padding: EdgeInsets.only(
                                                left: Get.width / 28,
                                                top:
                                                Get.width / 5.80),
                                            child: Column(
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .center,
                                                  children: [
                                                    Flexible(
                                                      child: Text(
                                                        "${_attendanceController.todayLead}",
                                                        style:
                                                        TextStyle(
                                                          color: AppColors
                                                              .dash_1,
                                                          fontSize: Get
                                                              .width /
                                                              AppFontsSize
                                                                  .appTitleHeaderTextSize3,
                                                          fontWeight:
                                                          FontWeight
                                                              .bold,
                                                          fontFamily:
                                                          "roboto",
                                                          letterSpacing:
                                                          1.0,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                        width:
                                                        Get.width /
                                                            15),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height:
                                                  Get.width / 15,
                                                ),
                                                Row(
                                                  children: [
                                                    Container(
                                                      decoration:
                                                      BoxDecoration(),
                                                      child:
                                                      Image.asset(
                                                        'assets/images/dash_1.png',
                                                        color: AppColors
                                                            .dash_1,
                                                        width:
                                                        Get.width /
                                                            12,
                                                        height:
                                                        Get.width /
                                                            16,
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width:
                                                      Get.width /
                                                          45,
                                                    ),
                                                    Flexible(
                                                      child: Text(
                                                        "Today Lead",
                                                        style:
                                                        TextStyle(
                                                          color: Colors
                                                              .black,
                                                          fontWeight:
                                                          FontWeight
                                                              .bold,
                                                          fontSize: Get
                                                              .width /
                                                              AppFontsSize
                                                                  .appRegularTextSiz6,
                                                          fontFamily:
                                                          "roboto",
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          onTap: () {
                                            Get.to(
                                                leadListScreen(
                                                  from: "dash",
                                                ));
                                          },
                                        ),
                                      ),
                                      SizedBox(
                                          width: Get.width / 28),
                                      Expanded(
                                        child: GestureDetector(
                                          child: Container(
                                            decoration:
                                            BoxDecoration(
                                              color:
                                              AppColors.white,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(
                                                      0.1),
                                                  spreadRadius: 5,
                                                  blurRadius: 7,
                                                  offset: Offset(0,
                                                      3), // changes position of shadow
                                                ),
                                              ],
                                              borderRadius:
                                              BorderRadius
                                                  .circular(
                                                  Get.width /
                                                      15),
                                            ),
                                            width: Get.width / 5.0,
                                            height: Get.width / 2.3,
                                            margin: EdgeInsets.only(
                                                right:
                                                Get.width / 28,
                                                left:
                                                Get.width / 28,
                                                bottom:
                                                Get.width / 26),
                                            padding:
                                            EdgeInsets.only(
                                                left:
                                                Get.width /
                                                    28,
                                                top: Get.width /
                                                    26),
                                            child: Column(
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .end,
                                                  children: [
                                                    // Flexible(
                                                    //   child:
                                                    //       CircularPercentIndicator(
                                                    //     radius:
                                                    //         20.0,
                                                    //     lineWidth:
                                                    //         2.0,
                                                    //     percent:
                                                    //         (double.tryParse(_attendanceController.visit_target_status) ??
                                                    //                 0.0) /
                                                    //             100,
                                                    //     center:
                                                    //         Text(
                                                    //       "${_attendanceController.visit_target_status}%",
                                                    //       style: TextStyle(
                                                    //           fontSize:
                                                    //               10.0,
                                                    //           fontWeight:
                                                    //               FontWeight.bold),
                                                    //     ),
                                                    //     progressColor:
                                                    //         Colors
                                                    //             .blue,
                                                    //     backgroundColor:
                                                    //         Colors.grey[
                                                    //             300]!,
                                                    //     circularStrokeCap:
                                                    //         CircularStrokeCap
                                                    //             .round,
                                                    //   ),
                                                    // )
                                                  ],
                                                ),
                                                SizedBox(
                                                  height:
                                                  Get.width /
                                                      7,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .center,
                                                  children: [
                                                    Flexible(
                                                      child: Text(
                                                        "${_attendanceController.today_followup}",
                                                        style:
                                                        TextStyle(
                                                          color: AppColors
                                                              .dash_1,
                                                          fontSize: Get
                                                              .width /
                                                              AppFontsSize
                                                                  .appTitleHeaderTextSize3,
                                                          fontWeight:
                                                          FontWeight
                                                              .bold,
                                                          fontFamily:
                                                          "roboto",
                                                          letterSpacing:
                                                          1.0,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                        width:
                                                        Get.width /
                                                            15),
                                                  ],
                                                  ),
                                                SizedBox(
                                                  height:
                                                  Get.width /
                                                      99,
                                                ),
                                                Row(
                                                  children: [
                                                    Container(
                                                      decoration:
                                                      BoxDecoration(),
                                                      child: Image
                                                          .asset(
                                                        'assets/images/tab5.png',
                                                        color: AppColors
                                                            .dash_4,
                                                        width:
                                                        Get.width /
                                                            12,
                                                        height:
                                                        Get.width /
                                                            16,
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width:
                                                      Get.width /
                                                          45,
                                                    ),
                                                    Flexible(
                                                      child: Text(
                                                        "Today's Follow Up",
                                                        style:
                                                        TextStyle(
                                                          color: Colors
                                                              .black,
                                                          fontSize: Get
                                                              .width /
                                                              AppFontsSize
                                                                  .appRegularTextSiz6,
                                                          fontWeight:
                                                          FontWeight
                                                              .bold,
                                                          fontFamily:
                                                          "roboto",
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          onTap: () {
                                            Get.to(
                                                leadListScreen(
                                                  from: "today_lead_follow",
                                                ));
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: GestureDetector(
                                          child: Container(
                                            decoration:
                                            BoxDecoration(
                                              color:
                                              AppColors.white,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(
                                                      0.1),
                                                  spreadRadius: 5,
                                                  blurRadius: 7,
                                                  offset: Offset(0,
                                                      3), // changes position of shadow
                                                ),
                                              ],
                                              borderRadius:
                                              BorderRadius
                                                  .circular(
                                                  Get.width /
                                                      15),
                                            ),
                                            width: Get.width / 5.0,
                                            height: Get.width / 2.3,
                                            margin: EdgeInsets.only(
                                                left:
                                                Get.width / 28,
                                                right:
                                                Get.width / 28,
                                                bottom:
                                                Get.width / 26),
                                            padding:
                                            EdgeInsets.only(
                                                left:
                                                Get.width /
                                                    28,
                                                top: Get.width /
                                                    26),
                                            child: Column(
                                              children: [
                                                SizedBox(
                                                  height:
                                                  Get.width /
                                                      28,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .center,
                                                  children: [
                                                    Flexible(
                                                      child: Text(
                                                        "${_attendanceController.todayPatientTreatment.toString()}",
                                                        style:
                                                        TextStyle(
                                                          color: AppColors
                                                              .dash_1,
                                                          fontSize: Get
                                                              .width /
                                                              AppFontsSize
                                                                  .appTitleHeaderTextSize1,
                                                          fontWeight:
                                                          FontWeight
                                                              .bold,
                                                          fontFamily:
                                                          "roboto",
                                                          letterSpacing:
                                                          1.0,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height:
                                                  Get.width /
                                                      10,
                                                ),
                                                Row(
                                                  children: [
                                                    Container(
                                                      decoration:
                                                      BoxDecoration(),
                                                      child: Image
                                                          .asset(
                                                        'assets/images/tab5.png',
                                                        color:
                                                        AppColors
                                                            .cyan,
                                                        width:
                                                        Get.width /
                                                            12,
                                                        height:
                                                        Get.width /
                                                            16,
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width:
                                                      Get.width /
                                                          45,
                                                    ),
                                                    Flexible(
                                                      child: Text(
                                                        "Today's Patient Treatment",
                                                        style:
                                                        TextStyle(
                                                          color: Colors
                                                              .black,
                                                          fontSize: Get
                                                              .width /
                                                              AppFontsSize
                                                                  .appRegularTextSize1,
                                                          fontWeight:
                                                          FontWeight
                                                              .bold,
                                                          fontFamily:
                                                          "roboto",
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          onTap: () {
                                            Get.to(
                                                treatmentListScreen(from: "treatment_Today_follow",));
                                          },
                                        ),
                                      ),
                                      SizedBox(
                                          width: Get.width / 28),
                                      Expanded(
                                        child: GestureDetector(
                                          child: Container(
                                            decoration:
                                            BoxDecoration(
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(
                                                      0.1),
                                                  spreadRadius: 5,
                                                  blurRadius: 7,
                                                  offset: Offset(0,
                                                      3), // changes position of shadow
                                                ),
                                              ],
                                              color:
                                              AppColors.white,
                                              borderRadius:
                                              BorderRadius
                                                  .circular(
                                                  Get.width /
                                                      15),
                                            ),
                                            width: Get.width / 5.0,
                                            height: Get.width / 2.3,
                                            margin: EdgeInsets.only(
                                                left:
                                                Get.width / 28,
                                                right:
                                                Get.width / 28,
                                                bottom:
                                                Get.width / 26),
                                            padding:
                                            EdgeInsets.only(
                                                left:
                                                Get.width /
                                                    28,
                                                top: Get.width /
                                                    26),
                                            child: Column(
                                              children: [
                                                SizedBox(
                                                  height:
                                                  Get.width /
                                                      28,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .center,
                                                  children: [
                                                    Flexible(
                                                      child: Text(
                                                        "${_attendanceController.over_due_followup.toString()}",
                                                        style:
                                                        TextStyle(
                                                          color: AppColors
                                                              .dash_4,
                                                          fontSize: Get
                                                              .width /
                                                              AppFontsSize
                                                                  .appTitleHeaderTextSize1,
                                                          fontWeight:
                                                          FontWeight
                                                              .bold,
                                                          fontFamily:
                                                          "roboto",
                                                          letterSpacing:
                                                          1.0,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height:
                                                  Get.width /
                                                      10,
                                                ),
                                                Row(
                                                  children: [
                                                    Container(
                                                      decoration:
                                                      BoxDecoration(),
                                                      child: Image
                                                          .asset(
                                                        'assets/images/tab5.png',
                                                        color:
                                                        AppColors
                                                            .cyan,
                                                        width:
                                                        Get.width /
                                                            12,
                                                        height:
                                                        Get.width /
                                                            16,
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width:
                                                      Get.width /
                                                          45,
                                                    ),
                                                    Flexible(
                                                      child: Text(
                                                        "Over Due Visit Follow Up",
                                                        style:
                                                        TextStyle(
                                                          color: Colors
                                                              .black,
                                                          fontSize: Get
                                                              .width /
                                                              AppFontsSize
                                                                  .appRegularTextSize1,
                                                          fontWeight:
                                                          FontWeight
                                                              .bold,
                                                          fontFamily:
                                                          "roboto",
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          onTap: () {

                                            Get.to(leadListScreen(from: "over_due_lead_follow",));
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),

                          ],
                        );
                      },
                    );
                  }
                }
              }),
              Obx(() => _dashBoardController.isLoading.value
                  ? displayLoader()
                  : Container()),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomAppBarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 50);
    path.quadraticBezierTo(
        size.width / 2, size.height, size.width, size.height - 50);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
