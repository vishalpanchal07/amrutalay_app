import 'dart:io';

import 'package:amrutalay/controller/timer_controller.dart';
import 'package:amrutalay/controller/visit_conrtroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import '../api/api_call.dart';

import '../common/app_colors.dart';
import '../common/app_string.dart';
import '../common/utils.dart';
import '../model/add_payment_Image_model.dart';
import '../model/add_payment_model.dart';
import '../model/get_payment_model.dart';

import '../model/payment_details_add_model.dart';
import '../model/search_payment_model.dart';

import '../model/view_payment_model.dart';
import 'dasboard_controller.dart';

class PaymentController extends GetxController {
  TimerController timerController = Get.put(TimerController());

  RxList<SearchPaymentModel> searchPaymentModel = <SearchPaymentModel>[].obs;
  late Future<SearchPaymentModel> searchPaymentObs;

  RxList<GetPaymentModel> getPaymentMonthModel = <GetPaymentModel>[].obs;
  late Future<GetPaymentModel> getPaymentMonthObs;

  RxList<AddPaymentModel> addPayment = <AddPaymentModel>[].obs;
  late Future<AddPaymentModel> addPaymentObs;

  RxList<ViewPaymentModel> viewPayment = <ViewPaymentModel>[].obs;
  late Future<ViewPaymentModel> viewPaymentObs;

  RxList<AddPaymentImageModel> addPaymentImageModel =
      <AddPaymentImageModel>[].obs;
  late Future<AddPaymentImageModel> addPaymentImageObs;

  VisitController _visitController = Get.put(VisitController());

  Utils _utils = Utils();

  String paymentStatusId = "1";

  RxString paymentStatus = "Cash".obs;

  TextEditingController fromDateController = TextEditingController();
  TextEditingController paymentDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();
  TextEditingController remarksController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  DashBoardController _dashBoardController = Get.put(DashBoardController());

  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var isLoading2 = false.obs;

  bool isSearch_Loading = false;

  File? selectedFile;

  DateTime? paymentDate = DateTime.now();

  final RxString selectCustomerName = "".obs;
  final RxString selectVisitTypeName = "".obs;

  final RxString selectCustomerID = "".obs;
  final RxString selectVisitTypeID = "".obs;

  DateTime? selectedDate;
  DateTime? selectedDate1;

  var currentMonthYear;

  var paymentID;

  bool isLoading_search = false;

  bool order = false;
  var IsNoOrder = 0;
  var visit_entry_id;

  String image = "";
  // File? selectedFile;

  List<String> imageList = [
    "assets/images/cal_1.png",
    "assets/images/cal_2.png",
    "assets/images/cal_3.png",
    "assets/images/cal_4.png",
    "assets/images/cal_5.png",
  ];

  final List<String> paymentModeList = ["Cash", "Cheque", "NEFT", "RTGS","DD"];

  final Map<String, String> paymentModeMap = {
    "Cash": "0",
    "Cheque": "1",
    "NEFT": "3",
    "RTGS": "4",
     "DD" : "5"
  };

  searchPaymentMonthListData(
      String? Month, String? Year, String CustomerID) async {
    isLoading(true);
    searchPaymentModel.clear();
    searchPaymentObs = APICall().searchPaymentResponse(Month, Year, CustomerID);
    searchPaymentObs.then((value) {
      if (value.data != null) {
        searchPaymentModel.addAll(
            value.data!.map((data) => SearchPaymentModel(data: [data])));
      }
      isLoading(false);
      update();
    });
  }

  // void viewExpenseEntryCall(
  //   String ExpenseEntryID,
  // ) {
  //   isLoading2(true);
  //   viewPaymentObs = APICall().viewPaymentListResponse(
  //     ExpenseEntryID,
  //   );
  //   viewPaymentObs.then((value) {
  //     viewPayment.add(value);
  //
  //     isLoading2(false);
  //     update();
  //     if (value.status.toString() == "200") {
  //       paymentStatusId = value.data!.paymentMode.toString();
  //       GetStorage().write("paymentStatusId", paymentStatusId);
  //       if (paymentStatusId.toString() == "1") {
  //         paymentStatus.value = "Cash";
  //         GetStorage().write("paymentStatus", paymentStatus.value);
  //         GetStorage().write("paymentStatusId", "1");
  //         print("Cash");
  //       } else if (paymentStatusId.toString() == "2") {
  //         paymentStatus.value = "Cheque";
  //         GetStorage().write("paymentStatus", paymentStatus.value);
  //         GetStorage().write("paymentStatusId", "1");
  //         print("Cheque");
  //       } else if (paymentStatusId.toString() == "3") {
  //         paymentStatus.value = "RTGS";
  //         GetStorage().write("paymentStatus", paymentStatus.value);
  //         GetStorage().write("paymentStatusId", "1");
  //         print("RTGS");
  //       } else if (paymentStatusId.toString() == "4") {
  //         paymentStatus.value = "NEFT";
  //         GetStorage().write("paymentStatus", paymentStatus.value);
  //         GetStorage().write("paymentStatusId", "1");
  //         print("NEFT");
  //       } else {
  //         paymentStatus.value = "Cash";
  //         GetStorage().write("paymentStatus", paymentStatus.value);
  //         GetStorage().write("paymentStatusId", "1");
  //         print("Cash");
  //       }
  //
  //       if (value.data!.paymentDate.toString().isNotEmpty) {
  //         String date = value.data!.paymentDate.toString();
  //         List<String> dateTimeParts1 = date.split('T');
  //         String dateOnly1 = dateTimeParts1[0];
  //         paymentDateController.text = DateFormat('dd/MM/yyyy')
  //             .format(DateFormat('dd/MM/yyyy').parse(dateOnly1));
  //         paymentDate =
  //             DateFormat('dd/MM/yyyy').parse(paymentDateController.text);
  //       } else {}
  //
  //       _visitController.selectCustomerName.value =
  //           value.data!.companyName.toString();
  //       _visitController.selectCustomerID.value =
  //           value.data!.companyID.toString();
  //
  //       amountController.text = value.data!.amount.toString();
  //       remarksController.text = value.data!.remarks.toString();
  //
  //       image = value.data!.image ?? '';
  //
  //       // GetStorage().write("expense_file_name", image ?? "");
  //     } else {
  //       Get.snackbar('Alert', AppStrings.NOT_DATA.toString(),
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
  void viewExpenseEntryCall(String ExpenseEntryID) {
    isLoading2(true);
    viewPaymentObs = APICall().viewPaymentListResponse(ExpenseEntryID);
    viewPaymentObs.then((value) {
      viewPayment.add(value);
      isLoading2(false);
      update();
      if (value.status.toString() == "200") {
        // Map paymentMode to paymentStatus and paymentStatusId
        // Set payment date
        // if (value.data!.paymentDate.toString().isNotEmpty) {
        //   String date = value.data!.paymentDate.toString();
        //   List<String> dateTimeParts1 = date.split('T');
        //   String dateOnly1 = dateTimeParts1[0];
        //   paymentDateController.text = DateFormat('dd/MM/yyyy')
        //       .format(DateFormat('yyyy-MM-dd').parse(dateOnly1));
        //   paymentDate = DateFormat('dd/MM/yyyy').parse(paymentDateController.text);
        // }
        String paymentMode = value.data!.paymentMode.toString();
        _visitController.selectCustomerName.value =
            value.data!.companyName.toString();
        _visitController.selectCustomerID.value =
            value.data!.companyID.toString();

        // Set amount and remarks
        amountController.text = value.data!.amount.toString();
        remarksController.text = value.data!.remarks.toString();
        paymentDateController.text = value.data!.paymentDate.toString();

        // Set image
        image = value.data!.image ?? '';
        switch (paymentMode) {
          case "0":
            paymentStatus.value = "Cash";
            paymentStatusId = "0";
            break;
          case "1":
            paymentStatus.value = "Cheque";
            paymentStatusId = "1";
            break;
          case "3":
            paymentStatus.value = "NEFT";
            paymentStatusId = "3";
            break;
          case "4":
            paymentStatus.value = "RTGS";
            paymentStatusId = "4";
            break;
          case "5":
            paymentStatus.value = "DD";
            paymentStatusId = "5";
            break;
          default:
            paymentStatus.value = "Select"; // Fallback to "Select" for invalid modes
            paymentStatusId = "";
            break;
        }
        GetStorage().write("paymentStatus", paymentStatus.value);
        GetStorage().write("paymentStatusId", paymentStatusId);



        // Set customer details

      } else {
        Get.snackbar('Alert', AppStrings.NOT_DATA.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
      }
    });
  }
  getPaymentMonthListData(String? Month, String? Year) async {
    isLoading(true);
    getPaymentMonthModel.clear();
    getPaymentMonthObs = APICall().getPaymentListResponse(Month, Year);
    getPaymentMonthObs.then((value) {
      if (value.data != null) {
        getPaymentMonthModel
            .addAll(value.data!.map((data) => GetPaymentModel(data: [data])));
      }
      isLoading(false);
      update();
    });
  }

  void addPaymentEntryImageCall(File? data, String? ExpenseID) {
    isLoading1(true);
    addPaymentImageObs = APICall().addPaymentImageResponse(data, ExpenseID);
    addPaymentImageObs.then((value) {
      addPaymentImageModel.clear();

      addPaymentImageModel.add(value);
      isLoading1(false);
      update();
      if (value.status.toString() == "200") {
        Get.snackbar('Alert', AppStrings.ADD_DATA.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.green);

        // Get.offAll(PaymentScreen());
        print("testing");
      } else {
        Get.snackbar('Alert', AppStrings.NOT_DATA.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
      }
    });
  }

  void addPaymentEntryCall(
    PaymentDetailsAddModel paymentDetailsAddModel,
  ) {
    isLoading1(true);
    addPaymentObs = APICall().addPaymentEntryResponse(
      paymentDetailsAddModel.customerID!,
      paymentDetailsAddModel.paymentDate!,
      paymentDetailsAddModel.amount!,
      paymentDetailsAddModel.remarks!,
      paymentDetailsAddModel.paymentMode!,
    );
    addPaymentObs.then((value) {
      addPayment.add(value);
      isLoading1(false);
      update();
      if (value.status.toString() == "200") {
        paymentID = value.paymentID.toString();

        if (paymentDetailsAddModel.SelectFile != null) {
          addPaymentEntryImageCall(
              paymentDetailsAddModel.SelectFile!, paymentID);
        } else {
          Get.snackbar('Alert', AppStrings.ADD_DATA.toString(),
              mainButton: TextButton(
                onPressed: () {
                  Get.back();
                },
                child: Text(
                  'Close',
                  style: TextStyle(
                      color: AppColors.white, fontWeight: FontWeight.bold),
                ),
              ),
              icon: Icon(Icons.notification_add, color: AppColors.white),
              colorText: AppColors.white,
              backgroundColor: Colors.green);
          // Get.offAll(PaymentScreen());
        }

        print("testing");
      } else {
        Get.snackbar('Alert', AppStrings.NOT_DATA.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
      }
    });
  }

  void updatePaymentEntryCall(
    String PaymentID,
    PaymentDetailsAddModel paymentDetailsAddModel,
  ) {
    isLoading1(true);
    addPaymentObs = APICall().editPaymentResponse(
      PaymentID,
      paymentDetailsAddModel.customerID!,
      paymentDetailsAddModel.paymentDate!,
      paymentDetailsAddModel.amount!,
      paymentDetailsAddModel.remarks!,
      paymentDetailsAddModel.paymentMode!,
    );
    addPaymentObs.then((value) {
      addPayment.add(value);
      isLoading1(false);
      update();
      if (value.status.toString() == "200") {
        paymentID = value.paymentID!.toString();

        if (paymentDetailsAddModel.SelectFile != null) {
          updatePaymentEntryImageCall(
              paymentDetailsAddModel.SelectFile!, paymentID);
        } else {
          Get.snackbar('Alert', AppStrings.EDIT_DATA.toString(),
              mainButton: TextButton(
                onPressed: () {
                  Get.back();
                },
                child: Text(
                  'Close',
                  style: TextStyle(
                      color: AppColors.white, fontWeight: FontWeight.bold),
                ),
              ),
              icon: Icon(Icons.notification_add, color: AppColors.white),
              colorText: AppColors.white,
              backgroundColor: Colors.green);
          // Get.offAll(PaymentScreen());
        }

        print("testing");
      } else {
        Get.snackbar('Alert', AppStrings.NOT_DATA.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
      }
    });
  }

  void updatePaymentEntryImageCall(File? data, String? ExpenseID) {
    isLoading1(true);
    addPaymentImageObs = APICall().addPaymentImageResponse(data, ExpenseID);
    addPaymentImageObs.then((value) {
      addPaymentImageModel.clear();

      addPaymentImageModel.add(value);
      isLoading1(false);
      update();
      if (value.status.toString() == "200") {
        Get.snackbar('Alert', AppStrings.EDIT_DATA.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.green);

        // Get.offAll(PaymentScreen());
        print("testing");
      } else {
        Get.snackbar('Alert', AppStrings.NOT_DATA.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
      }
    });
  }
}
