
import 'dart:io';
import 'package:amrutalay/controller/visit_conrtroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../model/DistributorByUser_Model.dart';
import '../model/OrderbyDistributor_Model.dart';
import '../model/add_order_image_model.dart';
import '../model/add_order_model.dart';
import '../model/brand_master_list_model.dart';
import '../model/cancle_order_model.dart';
import '../model/delete_order_model.dart';
import '../model/distibutor_list_model.dart';
import '../model/edit_requirements_model.dart';
import '../model/get_order_list_model.dart';
import '../model/item_details_model.dart';
import '../model/item_master_list_model.dart';
import '../model/search_order_model.dart';
import '../model/view_order_model.dart';

class OrderController extends GetxController {
  RxList<GetOrderListModel> orderDocumentList = <GetOrderListModel>[].obs;
  late Future<GetOrderListModel> orderDocumentListObs;

  RxList<DeleteOrderModel> deleteOrderDocument = <DeleteOrderModel>[].obs;
  late Future<DeleteOrderModel> deleteOrderDocumentObs;

  RxList<CancelOrderModel> cancelOrder = <CancelOrderModel>[].obs;
  late Future<CancelOrderModel> cancelOrderObs;

  RxList<AddOrderModel> addOrderDocument = <AddOrderModel>[].obs;
  late Future<AddOrderModel> addOrderDocumentObs;

  RxList<AddOrderImageModel> orderImageList = <AddOrderImageModel>[].obs;
  late Future<AddOrderImageModel> orderImageObs;

  RxList<SearchOrderModel> searchRequirementsModel = <SearchOrderModel>[].obs;
  late Future<SearchOrderModel> searchRequirementsObs;

  RxList<GetOrderListModel> getRequirementsModel = <GetOrderListModel>[].obs;
  late Future<GetOrderListModel> getRequirementsObs;

  RxList<AddOrderModel> editRequirementsModel = <AddOrderModel>[].obs;
  late Future<AddOrderModel> editRequirementsObs;

  RxList<BrandMasterListModel> brandMasterListModel = <BrandMasterListModel>[].obs;
  late Future<BrandMasterListModel> brandMasterListObs;

  RxList<ItemMasterListModel> itemMasterListModel = <ItemMasterListModel>[].obs;
  late Future<ItemMasterListModel> itemMasterListObs;

  RxList<DistributorListModel> distributorListModel = <DistributorListModel>[].obs;
  late Future<DistributorListModel> distributorListObs;

  RxList<DistributorByUserModel> distributorByUserModel = <DistributorByUserModel>[].obs;
  late Future<DistributorByUserModel> distributorByUserObs;

  RxList<OrderbyDistributorModel> orderByDistributorModel = <OrderbyDistributorModel>[].obs;
  late Future<OrderbyDistributorModel> orderByDistributorObs;
  RxList<EditRequirementDetailsModel> orderRequirementDetailsItemSavedItems = <EditRequirementDetailsModel>[].obs;
  var orderRequirementDetailsItemSavedList = <Map<String, dynamic>>[].obs;
  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController deliveryDateController = TextEditingController();
  TextEditingController remarksController = TextEditingController();
  TextEditingController qtyController = TextEditingController();
  TextEditingController rateController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController totalCalutionController = TextEditingController();

  VisitController _visitController = Get.put(VisitController());

  RxList<viewOrderModel> viewRequirementsModel = <viewOrderModel>[].obs;
  late Future<viewOrderModel> viewRequirementsObs;

  DateTime? selectedDate;
  DateTime? selectedDate1;
  String CuItemChildJson = "";
  DateTime? selected = DateTime.now();

  final RxString selectItemID = "".obs;
  final RxString selectItemName = "".obs;
  final RxString selectBrandID = "".obs;
  final RxString selectBrandName = "".obs;
  final RxString selectDistributorUserID = "".obs;
  final RxString selectDistributorUser = "".obs;

  bool isLoading_search = false;

  List<String> imageList = [
    "assets/images/cal_1.png",
    "assets/images/cal_2.png",
    "assets/images/cal_3.png",
    "assets/images/cal_4.png",
    "assets/images/cal_5.png",
  ];

  // void setItemID(String itemID) {
  //   print("Setting ItemID: $itemID"); // Debug log
  //   selectItemID.value = itemID;
  //   GetStorage().write('ItemID', selectItemID.value);
  //
  //   // Clear brand and rate fields
  //   selectBrandID.value = "";
  //   selectBrandName.value = "";
  //   rateController.clear();
  //   amountController.clear();
  //
  //   // Fetch brands for the selected item
  //   getBrandMasterListData(itemID).then((_) {
  //     print("BrandMasterListModel: ${brandMasterListModel.length}"); // Debug log
  //     if (brandMasterListModel.isNotEmpty &&
  //         brandMasterListModel.first.data != null &&
  //         brandMasterListModel.first.data!.length == 1) {
  //       // Auto-select the only brand
  //       var brand = brandMasterListModel.first.data!.first;
  //       print("Auto-selecting single brand: ${brand.brandName}, ID: ${brand.brandID}"); // Debug log
  //       selectBrandID.value = brand.brandID ?? "";
  //       selectBrandName.value = brand.brandName ?? "";
  //       GetStorage().write('BrandID', selectBrandID.value);
  //       // Fetch rate for the single brand
  //       fetchRateForItemAndBrand(itemID, selectBrandID.value);
  //     } else {
  //       print("Multiple or no brands found: ${brandMasterListModel.first.data?.length ?? 0}"); // Debug log
  //     }
  //     update(); // Ensure UI is updated
  //   });
  //
  //   print("ItemID set to: ${selectItemID.value}");
  // }
  void setItemID(
      String itemID,
      {
        String? from,
        String? brandID,
        String? brandName,
        String? rate,
        String? amount,
      }) {
    print("Setting ItemID: $itemID");
    selectItemID.value = itemID;
    GetStorage().write('ItemID', selectItemID.value);

    // Only clear fields if not in edit mode or if the itemID has changed
    if (selectBrandID.value.isEmpty || selectItemID.value != itemID) {
      selectBrandID.value = "";
      selectBrandName.value = "";
      rateController.clear();
      amountController.clear();
    }

    // Fetch brands for the selected item
    getBrandMasterListData(itemID).then((_) {
      print("BrandMasterListModel: ${brandMasterListModel.length}");
      if (brandMasterListModel.isNotEmpty &&
          brandMasterListModel.first.data != null &&
          brandMasterListModel.first.data!.length == 1) {
        // Auto-select the only brand
        var brand = brandMasterListModel.first.data!.first;
        print("Auto-selecting single brand: ${brand.brandName}, ID: ${brand.brandId}");
        selectBrandID.value = brand.brandId ?? "";
        selectBrandName.value = brand.brandName ?? "";
        GetStorage().write('BrandID', selectBrandID.value);
        fetchRateForItemAndBrand(itemID, selectBrandID.value);
      } else {
        print("Multiple or no brands found: ${brandMasterListModel.first.data?.length ?? 0}");
        // In edit mode, restore the previous brand and rate if provided
        if (from == "Edit" && brandID != null && brandID.isNotEmpty) {
          selectBrandID.value = brandID;
          selectBrandName.value = brandName ?? "";
          rateController.text = rate ?? "";
          amountController.text = amount ?? "";
        }
      }
      update();
    });

    print("ItemID set to: ${selectItemID.value}");
  }

  void setBrandID(String brandID) {
    selectBrandID.value = brandID;
    GetStorage().write('BrandID', selectBrandID.value);
    print("BrandID + ${selectBrandID.value}");
    update();
  }

  // void setBrandID(String brandID) {
  //   selectBrandID.value = brandID;
  //   GetStorage().write('BrandID', selectBrandID.value);
  //   print("BrandID + ${selectBrandID.value}");
  //   // Fetch rate when brand is selected
  //   if (selectItemID.value.isNotEmpty && brandID.isNotEmpty) {
  //     fetchRateForItemAndBrand(selectItemID.value, brandID);
  //   } else {
  //     rateController.clear();
  //     amountController.clear();
  //   }
  // }
  // void setBrandID(String brandID) {
  //   selectBrandID.value = brandID;
  //   GetStorage().write('BrandID', selectBrandID.value);
  //   update();
  // }

  void setDistributorUserID(String distributorUserID) {
    selectDistributorUserID.value = distributorUserID;
    GetStorage().write('DistributorUserID', selectDistributorUserID.value);
    print("DistributorUserID + ${selectDistributorUserID.value}");
  }


  void fetchRateForItemAndBrand(String itemID, String brandID) {
    try {
      print("Fetching rate for itemID: $itemID, brandID: $brandID"); // Debug log
      var brand = brandMasterListModel.firstWhere(
            (brandModel) => brandModel.data!.any(
              (data) => (data.itemID ?? data.itemID) == itemID && data.brandId == brandID,
        ),
        orElse: () => BrandMasterListModel(data: []),
      );
      print("Brand data: ${brand.data}"); // Debug log
      if (brand.data != null && brand.data!.isNotEmpty) {
        var brandData = brand.data!.firstWhere(
              (data) => (data.itemID ?? data.itemID) == itemID && data.brandId == brandID,
        );
        String fetchedRate = brandData.rate ?? "0.0";
        print("Fetched rate: $fetchedRate"); // Debug log
        rateController.text = double.parse(fetchedRate).toStringAsFixed(2);
        calculateTotalPrice();
      } else {
        print("No brand data found for itemID: $itemID, brandID: $brandID"); // Debug log
        rateController.clear();
        amountController.clear();
        Get.snackbar('Alert', 'No rate found for the selected item and brand',
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
      update(); // Ensure UI is updated
    } catch (e) {
      print("Error fetching rate: $e"); // Debug log
      rateController.clear();
      amountController.clear();
      Get.snackbar('Error', 'Unable to fetch rate: $e',
          colorText: AppColors.white, backgroundColor: Colors.red);
    }
  }

  void calculateTotalPrice() {
    try {
      double quantity = double.parse(qtyController.text.isEmpty ? '0' : qtyController.text);
      double unitPrice = double.parse(rateController.text.isEmpty ? '0' : rateController.text);
      double totalPrice = quantity * unitPrice;
      amountController.text = totalPrice.toStringAsFixed(2);
      update();
    } catch (e) {
      amountController.text = '';
    }
  }

  var siteName;
  var siteID;
  var distributorUserID;
  var fromDate;
  var toDate;
  var description;
  var totalCheckAmount;
  var orderEntryID;

  RxList<ItemDetails> savedItems = <ItemDetails>[].obs;
  List<Map<String, String>> ItemList = [];
  RxList<ItemDetails> editSavedItems = <ItemDetails>[].obs;
  List<Map<String, String>> editItemList = [];
  var totalAmount = 0.0.obs;
  File? selectedFile;

  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var isLoading2 = false.obs;
  var isLoading3 = false.obs;
  var isLoading4 = false.obs;
  var isLoading5 = false.obs;
  var isLoading6 = false.obs;
  var isLoading7 = false.obs;

  // void fetchRateForItemAndBrand(String itemID, String brandID) {
  //   try {
  //     print("Fetching rate for itemID: $itemID, brandID: $brandID");
  //     var brand = brandMasterListModel.firstWhere(
  //           (brandModel) => brandModel.data!.any(
  //             (data) => (data.itemId ?? data.itemId) == itemID && data.brandID == brandID,
  //       ),
  //       orElse: () => BrandMasterListModel(data: []),
  //     );
  //     print("Brand data: ${brand.data}");
  //     if (brand.data != null && brand.data!.isNotEmpty) {
  //       var brandData = brand.data!.firstWhere(
  //             (data) => (data.itemId ?? data.itemId) == itemID && data.brandID == brandID,
  //       );
  //       String fetchedRate = brandData.rate ?? "0.0";
  //       print("Fetched rate: $fetchedRate");
  //       rateController.text = double.parse(fetchedRate).toStringAsFixed(2);
  //       calculateTotalPrice();
  //     } else {
  //       print("No brand data found");
  //       rateController.clear();
  //       amountController.clear();
  //       Get.snackbar('Alert', 'No rate found for the selected item and brand',
  //           colorText: AppColors.white, backgroundColor: Colors.red);
  //     }
  //     update();
  //   } catch (e) {
  //     print("Error fetching rate: $e");
  //     rateController.clear();
  //     amountController.clear();
  //     Get.snackbar('Error', 'Unable to fetch rate: $e',
  //         colorText: AppColors.white, backgroundColor: Colors.red);
  //   }
  // }
  getItemMasterListData() async {
    isLoading3(true);
    itemMasterListObs = APICall().itemMasterListResponse();
    itemMasterListObs.then((value) {
      itemMasterListModel.clear();
      if (value.data != null) {
        itemMasterListModel.addAll(
            value.data!.map((data) => ItemMasterListModel(data: [data])));
      }
      isLoading3(false);
      update();
    });
  }

  getDistributorListData() async {
    isLoading5(true);
    distributorListObs = APICall().distributorUserListResponse();
    distributorListObs.then((value) {
      distributorListModel.clear();
      if (value.data != null) {
        distributorListModel.addAll(
            value.data!.map((data) => DistributorListModel(data: [data])));
      }
      isLoading5(false);
      update();
    });
  }

  // getBrandMasterListData(String itemID) async {
  //   isLoading4(true);
  //   brandMasterListObs = APICall().brandMasterListResponse(itemID);
  //   brandMasterListObs.then((value) {
  //     brandMasterListModel.clear();
  //     if (value.data != null) {
  //       brandMasterListModel.addAll(
  //           value.data!.map((data) => BrandMasterListModel(data: [data])));
  //     }
  //     isLoading4(false);
  //     update();
  //   });
  // }
  Future<void> getBrandMasterListData(String itemID) async {
    print("Fetching brands for ItemID: $itemID"); // Debug log
    isLoading4(true);
    try {
      brandMasterListObs = APICall().brandMasterListResponse(itemID);
      final value = await brandMasterListObs;
      brandMasterListModel.clear();
      if (value.data != null && value.data!.isNotEmpty) {
        brandMasterListModel.addAll(
            value.data!.map((data) => BrandMasterListModel(data: [data])).toList());
        print("Fetched ${value.data!.length} brands"); // Debug log
      } else {
        print("No brands found for ItemID: $itemID"); // Debug log
      }
    } catch (e) {
      print("Error fetching brands: $e"); // Debug log
      Get.snackbar('Error', 'Failed to fetch brands: $e',
          colorText: AppColors.white, backgroundColor: Colors.red);
    } finally {
      isLoading4(false);
      update(); // Ensure UI is updated
    }
  }

  cancelOrderListData(String orderID) async {
    isLoading(true);
    cancelOrderObs = APICall().cancelOrderResponse(orderID);
    cancelOrderObs.then((value) {
      cancelOrder.clear();
      isLoading(false);
      update();
      if (value.status == 200) {
        getRequirementListData(
            selected!.month.toString(), selected!.year.toString(),"");
        // Get.offAll(RequireMentScreen());
        Get.snackbar('Alert', "CancelOrder Successfully",
            colorText: AppColors.white, backgroundColor: Colors.green);
      } else if (value.status.toString() == "201") {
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

  void updateTotalAmount(double newTotalAmount) {
    totalAmount.value = newTotalAmount;
  }

  void addOrderImageCall(File? data, String? orderEntryID) {
    isLoading2(true);
    orderImageObs = APICall().addOrderImage(data, orderEntryID);
    orderImageObs.then((value) {
      orderImageList.clear();
      orderImageList.add(value);
      isLoading2(false);
      update();
      if (value.status.toString() == "200") {
        return;
      } else if (value.status.toString() == "201") {
        Get.snackbar('Alert', "Order data has been added",
            colorText: AppColors.white, backgroundColor: Colors.red);
        GetStorage().write("orderEntryID", "");
      } else {
        Get.snackbar('Alert', "something wrong",
            colorText: AppColors.white, backgroundColor: Colors.red);
        GetStorage().write("orderEntryID", "");
      }
    });
  }

  searchRequirementsListData(String? fromDate, String? toDate) async {
    isLoading1(true);
    searchRequirementsModel.clear();
    searchRequirementsObs =
        APICall().searchRequirementsResponse(fromDate, toDate);
    searchRequirementsObs.then((value) {
      if (value.data != null) {
        searchRequirementsModel.addAll(value.data!.map((data) => SearchOrderModel(data: [data])));
      }
      isLoading1(false);
      update();
    });
  }

  getRequirementListData(String? month, String? year,orderTodayDate) async {
    isLoading(true);
    getRequirementsModel.clear();
    getRequirementsObs = APICall().getRequirementsResponse(month, year,orderTodayDate);
    getRequirementsObs.then((value) {
      if (value.data != null) {
        getRequirementsModel
            .addAll(value.data!.map((data) => GetOrderListModel(data: [data])));
      }
      isLoading(false);
      update();
    });
  }




  void requirementListCall(String orderID) {
    isLoading2(true);
    viewRequirementsModel.clear();
    viewRequirementsObs = APICall().viewRequirements(orderID);
    viewRequirementsObs.then((value) {
      viewRequirementsModel.clear();
      savedItems.clear();
      ItemList.clear();
      editSavedItems.clear();
      editItemList.clear();
      viewRequirementsModel.add(value);

      if (value.status == 200) {
        _visitController.selectCustomerName.value =
            value.data![0].companyName.toString();
        _visitController.selectCustomerID.value =
            value.data![0].customerID.toString();
        selectDistributorUser.value = value.data![0].distibutorName.toString();
        selectDistributorUserID.value =
            value.data![0].distributorUserID.toString();
        siteName = value.data![0].companyName.toString();
        siteID = value.data![0].customerID.toString();
        distributorUserID = value.data![0].distributorUserID.toString();
        GetStorage().write('CustomerID', siteID);
        GetStorage().write('DistributorUserID', distributorUserID);
        fromDateController.text = value.data![0].orderDate.toString();
        toDateController.text = value.data![0].deliveryDate.toString();
        remarksController.text = value.data![0].remarks.toString();
        totalAmount.value = value.data![0].amount!;
        selectedDate = DateFormat('dd/MM/yyyy').parse(fromDateController.text);
        selectedDate1 = DateFormat('dd/MM/yyyy').parse(toDateController.text);

        for (var cuBidPartyChild in value.data![0].orderItems ?? []) {
          var itemId = int.tryParse(cuBidPartyChild.itemID.toString());
          var brandID = int.tryParse(cuBidPartyChild.brandID.toString());
          var quantity = double.tryParse(cuBidPartyChild.qty.toString());
          var rate = double.tryParse(cuBidPartyChild.rate.toString());
          var amount = double.tryParse(cuBidPartyChild.amount.toString());

          editSavedItems.add(ItemDetails(
            ItemName: cuBidPartyChild.itemName ?? '',
            ItemID: itemId.toString() ?? '',
            BrandName: cuBidPartyChild.brandName ?? '',
            BrandID: brandID.toString() ?? '',
            Qty: quantity ?? 0.0,
            Rate: rate ?? 0.0,
            Total: amount ?? 0.0,
          ));
          editItemList.add({
            'ItemID':  itemId.toString() ?? '',
            'BrandID':brandID.toString() ?? '',
            'Qty': quantity?.toString() ?? "0.0",
            'Rate': rate?.toString() ?? "0.0",
            'Total': amount?.toString() ?? "0.0",
          });
        }

        ItemDetails.totalAmount = 0;
        for (var item in editItemList) {
          if (item['Total'] != null &&
              double.tryParse(item['Total']!) != null) {
            ItemDetails.totalAmount += double.parse(item['Total']!);
            totalAmount.value = ItemDetails.totalAmount;
          }
        }
        GetStorage().write("ViewRequire", "true");
        isLoading2(false);
        update();
      } else if (value.status.toString() == "201") {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    });
  }

   addRequirementsCall(
      EditRequirementDetailsModel editRequirementDetailsModel,List<Map<String, dynamic>> orderDetailsJson) {
    isLoading2(true);
    addOrderDocumentObs = APICall().addRequirementsResponse(
      editRequirementDetailsModel.fromDate!,
      editRequirementDetailsModel.toDate!,
      editRequirementDetailsModel.remarks!,
      editRequirementDetailsModel.totalAmount!,
      orderDetailsJson,
    );
    addOrderDocumentObs.then((value) {
      addOrderDocument.clear();
      addOrderDocument.add(value);
      isLoading2(false);
      update();

      if (value.status == 200) {
        orderEntryID = value.data![0].orderID!.toString();
        GetStorage().write("orderEntryID", orderEntryID);
        getRequirementListData(
            selected!.month.toString(), selected!.year.toString(),"");
        // Get.offAll(RequireMentScreen());
        // Get.offAll(CompanyListScreen(selectedBit: GetStorage().read("selectedBit"),));
        // print("Back CompanyList -->${Get.offAll(CompanyListScreen(selectedBit: GetStorage().read("selectedBit"),))}");
        Get.back(
            closeOverlays: true);
        Get.snackbar('Alert',"Order data has been added",
            colorText: AppColors.white, backgroundColor: Colors.green);
      } else if (value.status == 201) {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    });
  }

  void editRequirementsCall(
      EditRequirementDetailsModel editRequirementDetailsModel,List<Map<String, dynamic>> orderDetailsJson,
      String orderID,
      ) {
    isLoading2(true);
    editRequirementsObs = APICall().editRequirementsResponse(
        editRequirementDetailsModel.fromDate!,
        editRequirementDetailsModel.toDate!,
        editRequirementDetailsModel.remarks!,
        editRequirementDetailsModel.totalAmount!,
        orderDetailsJson,
      //  editRequirementDetailsModel.orderDetailsJson!,
        orderID);
    editRequirementsObs.then((value) {
      editRequirementsModel.clear();
      editRequirementsModel.add(value);
      isLoading2(false);
      update();
      if (value.status == 200) {
        orderEntryID = value.data![0].orderID!.toString();
        GetStorage().write("orderEntryID", orderEntryID);
        getRequirementListData(
            selected!.month.toString(), selected!.year.toString(),"");
        // Get.offAll(RequireMentScreen());
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.green);
      } else if (value.status == 201) {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    });
  }

  // Future<void> loadPdf(String id, String kg, String printType) async {
  //   isLoading(true);
  //   try {
  //     final pdfData = await APICall().fetchSalesReturnPdf(id, kg, printType);
  //     setState(() {
  //       _pdfData = pdfData; // Store Uint8List in state
  //     });
  //     isLoading(false);
  //   } catch (e) {
  //     isLoading(false);
  //     Get.snackbar("Error", "Failed to load PDF: $e",
  //         colorText: AppColors.white, backgroundColor: Colors.red);
  //     print("Error loading PDF: $e");
  //   }
  // }
}