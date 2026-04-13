import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../model/attendance_model.dart';
import '../model/break_in_attedance_model.dart';
import '../model/current_location_model.dart';
import 'dasboard_controller.dart';

class AttendanceController extends GetxController {
  RxList<AttendanceModel> attendanceModel = <AttendanceModel>[].obs;
  late Future<AttendanceModel> attendanceObs;

  RxList<BreakInAttendanceModel> breakAttendanceModel =
      <BreakInAttendanceModel>[].obs;
  late Future<BreakInAttendanceModel> breakAttendanceObs;

  RxList<CurrentLocationModel> currentLocationModel =
      <CurrentLocationModel>[].obs;
  late Future<CurrentLocationModel> currentLocationObs;

  DashBoardController _dashBoardController = Get.put(DashBoardController());

  var isLoading = false.obs;
  var isUserLoggedIn = false.obs;

  TextEditingController nextFollowupController = TextEditingController();

  final RxBool isClockedIn = false.obs;
  final RxBool isBreakClockedIn = false.obs;
  final RxBool isSwitchEnabled = true.obs;
  RxString clockInTime = "00:00".obs;
  RxString clockOutTime = "00:00".obs;

  RxString breakClockInTime = "00:00".obs;
  RxString breakClockOutTime = "00:00".obs;

  RxBool visit = false.obs;
  var outTime;
  var inTime;
  var breakOutTime;
  var breakInTime;
  var current_orders;
  var prev_orders;
  var current_payment;
  var sales_target_status;
  var visit_target_status;
  var payment_target_status;
  var prev_payment;
  var current_sales;
  var prev_sales;
  var current_visits;
  var prev_visits;
  var todayLead;
  var todayPatientTreatment;
  var over_due_followup;
  var today_followup;
  bool order = false;
  var IsNoOrder = 0;
  DateTime? selectedDate;
  DateTime? lastCheckInDate;
  DateTime? lastBreakCheckInDate;
  String switchStatus = "enabled";
  String breakSwitchStatus = "enabled";
  DateTime currentDate = DateTime.now();
// Add these methods to your AttendanceController
  void updateSwitchStatus() {
    print(" updateSwitchStatus called");
    print(" Current inTime: $inTime");
    print(" Current outTime: $outTime");

    bool isInTimeEmpty = (inTime == null || inTime.isEmpty || inTime == "00:00");
    bool isOutTimeEmpty = (outTime == null || outTime.isEmpty || outTime == "00:00");

    if (isInTimeEmpty && isOutTimeEmpty) {
      // Case 1: No attendance - switch DISABLED (grey thumb)
      switchStatus = "disabled";
      print(" Case 1: No attendance - Switch DISABLED (Grey thumb)");
    } else if (!isInTimeEmpty && isOutTimeEmpty) {
      // Case 2: IN time set - switch ENABLED (appColor thumb)
      switchStatus = "enabled";
      print(" Case 2: IN set - Switch ENABLED (AppColor thumb)");
    } else if (!isInTimeEmpty && !isOutTimeEmpty) {
      // Case 3: Both times set - switch DISABLED (grey thumb)
      switchStatus = "disabled";
      print(" Case 3: Both times set - Switch DISABLED (Grey thumb)");
    } else {
      switchStatus = "disabled";
      print(" Case 4: Default - Switch DISABLED (Grey thumb)");
    }

    update();
  }
  String getAttendanceButtonText() {
    bool isInTimeEmpty = (inTime == null || inTime.isEmpty || inTime == "00:00");
    bool isOutTimeEmpty = (outTime == null || outTime.isEmpty || outTime == "00:00");

    if (isInTimeEmpty && isOutTimeEmpty) {
      return " Out"; // Default state - show "Out"
    } else if (!isInTimeEmpty && isOutTimeEmpty) {
      return " In"; // After clicking IN - show "In"
    } else if (!isInTimeEmpty && !isOutTimeEmpty) {
      return " Out"; // After clicking OUT - show "Out"
    } else {
      return " Out"; // Default
    }
  }
  void updateBreakSwitchStatus() {
    print(" updateBreakSwitchStatus called");
    print(" Current breakInTime: $breakInTime");
    print(" Current breakOutTime: $breakOutTime");

    bool isBreakInEmpty = (breakInTime == null || breakInTime.isEmpty || breakInTime == "00:00");
    bool isBreakOutEmpty = (breakOutTime == null || breakOutTime.isEmpty || breakOutTime == "00:00");

    // Check if attendance IN time is set (prerequisite for break)
    bool isAttendanceInSet = (inTime != null && inTime.isNotEmpty && inTime != "00:00");
    bool isAttendanceOutSet = (outTime != null && outTime.isNotEmpty && outTime != "00:00");

    print(" isAttendanceInSet: $isAttendanceInSet");
    print(" isAttendanceOutSet: $isAttendanceOutSet");
    print(" isBreakInEmpty: $isBreakInEmpty");
    print(" isBreakOutEmpty: $isBreakOutEmpty");

    if (!isAttendanceInSet) {
      // Case 1: Attendance IN not set - break DISABLED
      breakSwitchStatus = "disabled";
      print(" Case 1: Attendance IN not set - Break Switch DISABLED");
    } else if (isAttendanceOutSet) {
      // Case 2: Already clocked OUT - break DISABLED
      breakSwitchStatus = "disabled";
      print(" Case 2: Already clocked OUT - Break Switch DISABLED");
    } else if (isBreakInEmpty && isBreakOutEmpty) {
      // Case 3: No break recorded - break ENABLED for break IN
      breakSwitchStatus = "disabled";
      print(" Case 3: No break - Break Switch ENABLED (Break IN)");
    } else if (!isBreakInEmpty && isBreakOutEmpty) {
      // Case 4: Break IN set, Break OUT empty - break ENABLED for break OUT
      breakSwitchStatus = "enabled";
      print(" Case 4: Break IN set - Break Switch ENABLED (Break OUT)");
    } else if (!isBreakInEmpty && !isBreakOutEmpty) {
      // Case 5: Both break times set - break DISABLED
      breakSwitchStatus = "disabled";
      print(" Case 5: Both break times set - Break Switch DISABLED");
    } else {
      // Default case
      breakSwitchStatus = "enabled";
      print(" Case 6: Default - Break Switch DISABLED");
    }

    update();
  }
  String getBreakButtonText() {
    bool isBreakInEmpty = (breakInTime == null || breakInTime.isEmpty || breakInTime == "00:00");
    bool isBreakOutEmpty = (breakOutTime == null || breakOutTime.isEmpty || breakOutTime == "00:00");

    // Check if attendance IN is set (prerequisite)
    bool isAttendanceInSet = (inTime != null && inTime.isNotEmpty && inTime != "00:00");

    print(" getBreakButtonText - isBreakInEmpty: $isBreakInEmpty, isBreakOutEmpty: $isBreakOutEmpty");

    if (!isAttendanceInSet) {
      return " In"; // Show "In" but switch will be disabled
    } else if (isBreakInEmpty && isBreakOutEmpty) {
      return " In"; // Show "In" when no break recorded (ready for break IN)
    } else if (!isBreakInEmpty && isBreakOutEmpty) {
      return " Out"; // Show "Out" when Break IN is set (ready for break OUT)
    } else if (!isBreakInEmpty && !isBreakOutEmpty) {
      return " In"; // Show "In" when both break times set (break completed)
    } else {
      return " In"; // Default
    }
  }
  // void attendanceCall() {
  //   isLoading(true);
  //   attendanceObs = APICall().attendanceResponse();
  //   attendanceObs.then((value) {
  //     attendanceModel.clear();
  //     attendanceModel.add(value);
  //     isLoading(false);
  //     update();
  //     if (value.status.toString() == 200) {
  //       currentLocationCall();
  //       _dashBoardController.currentMonthDashBoardCall(
  //           "True"
  //       );
  //       // _dashBoardController.currentMonthDashBoardCall("False");
  //     } else if (value.status.toString() == 201) {
  //       Get.snackbar('Alert', value.message.toString(),
  //           mainButton: TextButton(
  //             onPressed: () {
  //               Get.back();
  //             },
  //             child: Text(
  //               'Close',
  //               style: TextStyle(
  //                   color: AppColors.white, fontWeight: FontWeight.bold),
  //             ),
  //           ),
  //           icon: Icon(Icons.notification_add, color: AppColors.white),
  //           colorText: AppColors.white,
  //           backgroundColor: Colors.red);
  //     }
  //   });
  // }
  // void attendanceCall() {
  //   isLoading(true);
  //   attendanceObs = APICall().attendanceResponse();
  //   attendanceObs.then((value) {
  //     attendanceModel.clear();
  //     attendanceModel.add(value);
  //     isLoading(false);
  //
  //     if (value.status.toString() == "200") {
  //       print("✅ Attendance API Success");
  //
  //       // Update times from API response
  //       if (value.data != null && value.data!.isNotEmpty) {
  //         var attendanceData = value.data!.first;
  //         inTime = attendanceData.starTime ?? "00:00";
  //         outTime = attendanceData.endTime ?? "00:00";
  //
  //         print("🕒 API Response - inTime: $inTime, outTime: $outTime");
  //       }
  //
  //       // Update switch status after getting API response
  //       updateSwitchStatus();
  //
  //       currentLocationCall();
  //       _dashBoardController.currentMonthDashBoardCall("True");
  //
  //     } else if (value.status.toString() == "201") {
  //       print("❌ Attendance API Failed");
  //       Get.snackbar(
  //           'Alert',
  //           value.message.toString(),
  //           mainButton: TextButton(
  //             onPressed: () => Get.back(),
  //             child: Text('Close', style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold)),
  //           ),
  //           icon: Icon(Icons.notification_add, color: AppColors.white),
  //           colorText: AppColors.white,
  //           backgroundColor: Colors.red
  //       );
  //     }
  //
  //     update();
  //   }).catchError((error) {
  //     isLoading(false);
  //     print("❌ Attendance API Error: $error");
  //     update();
  //   });
  // }
  void attendanceCall() {
    isLoading(true);
    attendanceObs = APICall().attendanceResponse();
    attendanceObs.then((value) {
      attendanceModel.clear();
      attendanceModel.add(value);
      isLoading(false);

      if (value.status.toString() == "200") {
        print(" Attendance API Success");

        // CRITICAL: Update times from API response
        if (value.data != null && value.data!.isNotEmpty) {
          var attendanceData = value.data!.first;

          // Update controller with fresh data from API
          inTime = attendanceData.starTime ?? "00:00";
          outTime = attendanceData.endTime ?? "00:00";

          print(" API Response Updated - inTime: $inTime");
          print(" API Response Updated - outTime: $outTime");
        }

        // Update switch status with new data
        updateSwitchStatus();

        // Refresh dashboard to get latest data
        currentLocationCall();
        _dashBoardController.currentMonthDashBoardCall(
           // "True"
        );

        // Show success message
        Get.snackbar(
          'Success',
          'Attendance updated successfully',
          colorText: AppColors.white,
          backgroundColor: Colors.green,
        );

      } else if (value.status.toString() == "201") {
        print(" Attendance API Failed");
        Get.snackbar(
            'Alert',
            value.message.toString(),
            colorText: AppColors.white,
            backgroundColor: Colors.red
        );
      }

      update();
    }).catchError((error) {
      isLoading(false);
      print(" Attendance API Error: $error");
      Get.snackbar(
          'Error',
          'Failed to update attendance',
          colorText: AppColors.white,
          backgroundColor: Colors.red
      );
      update();
    });
  }
  void breakAttendanceCall() {
    isLoading(true);
    breakAttendanceObs = APICall().breakAttendanceResponse();
    breakAttendanceObs.then((value) {
      breakAttendanceModel.clear();
      breakAttendanceModel.add(value);
      isLoading(false);

      if (value.status.toString() == "200") {
        print(" Break Attendance API Success");

        // CRITICAL: Update break times from API response
        if (value.data != null && value.data!.isNotEmpty) {
          var breakAttendanceData = value.data!.first;

          // Update controller with fresh data from API
          breakInTime = breakAttendanceData.breakInTime ?? "00:00";
          breakOutTime = breakAttendanceData.breakOutTime ?? "00:00";

          print(" Break API Response Updated - breakInTime: $breakInTime");
          print(" Break API Response Updated - breakOutTime: $breakOutTime");
        }

        // Update break switch status with new data
        updateBreakSwitchStatus();

        // Refresh dashboard to get latest data
        currentLocationCall();
        _dashBoardController.currentMonthDashBoardCall(
         //   "True"
        );

        // Show success message
        Get.snackbar(
          'Success',
          'Break updated successfully',
          colorText: AppColors.white,
          backgroundColor: Colors.green,
        );

      } else if (value.status.toString() == "201") {
        print(" Break Attendance API Failed");
        Get.snackbar(
            'Alert',
            value.message.toString(),
            colorText: AppColors.white,
            backgroundColor: Colors.red
        );
      }

      update();
    }).catchError((error) {
      isLoading(false);
      print(" Break Attendance API Error: $error");
      Get.snackbar(
          'Error',
          'Failed to update break',
          colorText: AppColors.white,
          backgroundColor: Colors.red
      );
      update();
    });
  }
  // void breakAttendanceCall() {
  //   isLoading(true);
  //   breakAttendanceObs = APICall().breakAttendanceResponse();
  //   breakAttendanceObs.then((value) {
  //     breakAttendanceModel.clear();
  //     breakAttendanceModel.add(value);
  //     isLoading(false);
  //     update();
  //     if (value.status.toString() == 200) {
  //       currentLocationCall();
  //       _dashBoardController.currentMonthDashBoardCall(
  //           "True"
  //       );
  //       // _dashBoardController.currentMonthDashBoardCall("False");
  //     } else if (value.status.toString() == "201") {
  //       Get.snackbar('Alert', value.message.toString(),
  //           mainButton: TextButton(
  //             onPressed: () {
  //               Get.back();
  //             },
  //             child: Text(
  //               'Close',
  //               style: TextStyle(
  //                   color: AppColors.white, fontWeight: FontWeight.bold),
  //             ),
  //           ),
  //           icon: Icon(Icons.notification_add, color: AppColors.white),
  //           colorText: AppColors.white,
  //           backgroundColor: Colors.red);
  //     }
  //   });
  // }

  void currentLocationCall() {
    isLoading(true);
    currentLocationObs = APICall().currentLocationResponse();
    currentLocationObs.then((value) {
      currentLocationModel.clear();
      currentLocationModel.add(value);
      isLoading(false);
      update();
      if (value.status == 200) {
        // _dashBoardController.dashboardCall();
      } else if (value.status.toString() == "201") {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    });
  }
}
