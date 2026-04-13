import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';

import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../common/app_string.dart';
import '../common/utils.dart';
import '../model/add_expense_image_model.dart';
import '../model/add_expense_model.dart';
import '../model/delete_expense_model.dart';
import '../model/expense_details_model.dart';
import '../model/get_expense_list_model.dart';
import '../model/get_expense_type_list_model.dart';
import '../model/search_expense_model.dart';
import '../model/view_expense_model.dart';

class ExpenseController extends GetxController {
  RxList<GetExpenseListModel> expenseListModel = <GetExpenseListModel>[].obs;
  late Future<GetExpenseListModel> expenseListObs;

  RxList<AddExpenseModel> addExpense = <AddExpenseModel>[].obs;
  late Future<AddExpenseModel> addExpenseObs;

  RxList<GetExpenseTypeListModel> expenseTypeListModel =
      <GetExpenseTypeListModel>[].obs;
  late Future<GetExpenseTypeListModel> expenseTypeLListObs;

  RxList<AddExpenseImageModel> addExpenseImageModel =
      <AddExpenseImageModel>[].obs;
  late Future<AddExpenseImageModel> addExpenseImageObs;

  RxList<DeleteExpenseModel> deleteExpenseModel = <DeleteExpenseModel>[].obs;
  late Future<DeleteExpenseModel> deleteExpenseObs;

  RxList<SearchExpenseModel> searchExpenseModel = <SearchExpenseModel>[].obs;
  late Future<SearchExpenseModel> searchExpenseObs;

  RxList<ViewExpenseModel> viewExpense = <ViewExpenseModel>[].obs;
  late Future<ViewExpenseModel> viewExpenseObs;

  TextEditingController dateController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController remarksController = TextEditingController();
  DateTime? expenseDate = DateTime.now();

  //VisitController _visitController = Get.put(VisitController());

  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var isLoading2 = false.obs;
  var isLoading3 = false.obs;
  var expenseId;

  RxString selectedExpenseType = "".obs;
  RxString selectedExpenseTypeID = "".obs;

  // RxString selectedCustomer = "".obs;
  // String? selectedCustomerID = "";

  DateTime? selectedDate;
  DateTime? selectedDate1;

  bool isSearch_Loading = false;
  bool order = false;

  var image;

  File? selectedFile;

  var currentMonthYear;

  DateTime? selected;

  Utils _utils = Utils();

  List<String> imageList = [
    "assets/images/cal_1.png",
    "assets/images/cal_2.png",
    "assets/images/cal_3.png",
    "assets/images/cal_4.png",
    "assets/images/cal_5.png",
  ];

  String statusText = "";

  String approved = "";
  String disapproved = "";

  void setExpenseTypeID(String ExpenseTypeID) {
    selectedExpenseTypeID.value = ExpenseTypeID;

    GetStorage().write('ExpenseTypeID', selectedExpenseTypeID.value);

    print("CustomerID + ${selectedExpenseTypeID.value}");
  }

  void deleteExpense(String ExpenseEntryID) {
    isLoading1(true);

    deleteExpenseObs = APICall().deleteExpense(ExpenseEntryID);
    deleteExpenseObs.then((value) {
      deleteExpenseModel.clear();

      deleteExpenseModel.add(value);

      if (value.status == 200) {
        getExpenseMonthListData(
            selected!.month.toString(), selected!.year.toString());
        // Get.to(ExpenseScreen());
        Get.snackbar('Alert', AppStrings.DELETE_DATA,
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

        isLoading1(false);
        update();
      } else if (value.status == 201) {
        getExpenseMonthListData(
            selected!.month.toString(), selected!.year.toString());

        Get.snackbar('Alert', value.message.toString(),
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

  searchExpenseListData(
    String FromDate,
    String ToDate,
    String CustomerID,
  ) async {
    isLoading(true);
    searchExpenseModel.clear();
    searchExpenseObs = APICall().searchExpenseResponse(
      FromDate,
      ToDate,
      CustomerID,
    );
    searchExpenseObs.then((value) {
      if (value.data != null) {
        searchExpenseModel.addAll(
            value.data!.map((data) => SearchExpenseModel(data: [data])));
      }
      isLoading(false);
      update();
    });
  }

  getExpenseMonthListData(String? Month, String? Year) async {
    isLoading(true);
    expenseListModel.clear();
    expenseListObs = APICall().expenseMonthListResponse(Month, Year);
    expenseListObs.then((value) {
      if (value.data != null) {
        expenseListModel.addAll(
            value.data!.map((data) => GetExpenseListModel(data: [data])));
      }

      // currentBalance.value = value.currentBalance!;

      isLoading(false);
      update();
    });
  }

  getExpenseTypeListData() async {
    isLoading3(true);

    expenseTypeLListObs = APICall().expenseTypeListResponse();
    expenseTypeLListObs.then((value) {
      expenseTypeListModel.clear();
      if (value.data != null) {
        expenseTypeListModel.addAll(
            value.data!.map((data) => GetExpenseTypeListModel(data: [data])));
      }
      isLoading3(false);
      update();
    });
  }

  void addExpenseEntryImageCall(File? data, String? ExpenseID) {
    isLoading1(true);
    addExpenseImageObs = APICall().addExpenseEntryImage(data, ExpenseID);
    addExpenseImageObs.then((value) {
      addExpenseImageModel.clear();

      addExpenseImageModel.add(value);
      isLoading1(false);
      update();
      if (value.status == 200) {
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

        // Get.offAll(ExpenseScreen());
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

  void addExpenseEntryCall(
    ExpenseDetailsAddModel editExpenseDetailsModel,
  ) {
    isLoading1(true);
    addExpenseObs = APICall().addExpenseEntryResponse(
      editExpenseDetailsModel.customerID!,
      editExpenseDetailsModel.expenseDate!,
      editExpenseDetailsModel.expenseTypeID!,
      editExpenseDetailsModel.expenseDetail!,
      editExpenseDetailsModel.amount!,
    );
    addExpenseObs.then((value) {
      addExpense.add(value);
      isLoading1(false);
      update();
      if (value.status == 200) {
        expenseId = value.data![0].expenseEntryID.toString();

        if (editExpenseDetailsModel.SelectFile != null) {
          addExpenseEntryImageCall(
              editExpenseDetailsModel.SelectFile!, expenseId);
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
          // Get.offAll(ExpenseScreen());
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

  void viewExpenseEntryCall(
    String ExpenseEntryID,
  ) {
    isLoading2(true);
    viewExpenseObs = APICall().viewExpenseListResponse(
      ExpenseEntryID,
    );
    viewExpenseObs.then((value) {
      viewExpense.add(value);

      isLoading2(false);
      update();
      if (value.status == 200) {
        if (value.data![0].expenseDate.toString().isNotEmpty) {
          String date = value.data![0].expenseDate.toString();
          List<String> dateTimeParts1 = date.split('T');
          String dateOnly1 = dateTimeParts1[0];
          dateController.text = DateFormat('dd/MM/yyyy')
              .format(DateFormat('dd/MM/yyyy').parse(dateOnly1));
          expenseDate = DateFormat('dd/MM/yyyy').parse(dateController.text);
        } else {}

        selectedExpenseType.value = value.data![0].expenseName.toString();
        selectedExpenseTypeID.value = value.data![0].expenseTypeID.toString();

        // _visitController.selectCustomerName.value =
        //     value.data![0].customerName.toString();
        // _visitController.selectCustomerID.value =
        //     value.data![0].customerID.toString();

        amountController.text = value.data![0].amount.toString();
        remarksController.text = value.data![0].expenseDetails.toString();

        image = value.data![0].image ?? '';

        // GetStorage().write("expense_file_name", image ?? "");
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

  void updateExpenseEntryCall(
    String ExpenseEntryID,
    ExpenseDetailsAddModel editExpenseDetailsModel,
  ) {
    isLoading1(true);
    addExpenseObs = APICall().editExpenseEntryResponse(
      ExpenseEntryID,
      editExpenseDetailsModel.customerID!,
      editExpenseDetailsModel.expenseDate!,
      editExpenseDetailsModel.expenseTypeID!,
      editExpenseDetailsModel.expenseDetail!,
      editExpenseDetailsModel.amount!,
    );
    addExpenseObs.then((value) {
      addExpense.add(value);
      isLoading1(false);
      update();
      if (value.status == 200) {
        expenseId = value.data![0].expenseEntryID!.toString();

        if (editExpenseDetailsModel.SelectFile != null) {
          updateExpenseEntryImageCall(
              editExpenseDetailsModel.SelectFile!, expenseId);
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
          // Get.offAll(ExpenseScreen());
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

  void updateExpenseEntryImageCall(File? data, String? ExpenseID) {
    isLoading1(true);
    addExpenseImageObs = APICall().addExpenseEntryImage(data, ExpenseID);
    addExpenseImageObs.then((value) {
      addExpenseImageModel.clear();

      addExpenseImageModel.add(value);
      isLoading1(false);
      update();
      if (value.status == 200) {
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

        // Get.offAll(ExpenseScreen());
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
