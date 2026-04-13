import 'dart:io';
import 'package:amrutalay/controller/timer_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../api/api_call.dart';

import '../model/get_sales_model.dart';

import '../model/search_sales_model.dart';
import 'dasboard_controller.dart';

class SalesController extends GetxController {
  TimerController timerController = Get.put(TimerController());



  RxList<GetSalesModel> getSalesMonthModel = <GetSalesModel>[].obs;
  late Future<GetSalesModel> getSalesMonthObs;

  RxList<SearchSalesModel> searchSalesModel = <SearchSalesModel>[].obs;
  late Future<SearchSalesModel> searchSalesObs;


  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();

  DashBoardController _dashBoardController = Get.put(DashBoardController());

  var isLoading = false.obs;
  var isLoading1 = false.obs;

  bool isSearch_Loading = false;

  final RxString selectCustomerName = "".obs;
  final RxString selectVisitTypeName = "".obs;

  final RxString selectCustomerID = "".obs;
  final RxString selectVisitTypeID = "".obs;

  DateTime? selectedDate;
  DateTime? selectedDate1;

  var currentMonthYear;

  bool isLoading_search = false;

  bool order = false;
  var IsNoOrder = 0;
  var visit_entry_id;

  String image = "";
  File? selectedFile;


  List<String> imageList = [
    "assets/images/cal_1.png",
    "assets/images/cal_2.png",
    "assets/images/cal_3.png",
    "assets/images/cal_4.png",
    "assets/images/cal_5.png",
  ];



  getSalesMonthListData(String? Month, String? Year) async {
    isLoading(true);
    getSalesMonthModel.clear();
    getSalesMonthObs = APICall().getSalesListResponse(Month, Year);
    getSalesMonthObs.then((value) {
      if (value.data != null) {
        getSalesMonthModel
            .addAll(value.data!.map((data) => GetSalesModel(data: [data])));
      }
      isLoading(false);
      update();
    });
  }

  searchSalesMonthListData(
      String? Month, String? Year, String CustomerID) async {
    isLoading(true);
    searchSalesModel.clear();
    searchSalesObs = APICall().searchSalesResponse(Month, Year, CustomerID);
    searchSalesObs.then((value) {
      if (value.data != null) {
        searchSalesModel.addAll(
            value.data!.map((data) => SearchSalesModel(data: [data])));
      }
      isLoading(false);
      update();
    });
  }
}
