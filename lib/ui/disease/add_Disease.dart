import 'package:amrutalay/controller/disease_Controller.dart';
import 'package:amrutalay/ui/disease/diseaseList_Screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/utils.dart';

class addDisease extends StatefulWidget {
  String? from;
  String? diseaseId;
  String? diseaseName;
  String? remarks;

  addDisease({super.key, this.from, this.diseaseId, this.diseaseName, this.remarks});

  @override
  State<addDisease> createState() => _addDiseaseState();
}

class _addDiseaseState extends State<addDisease> {
  DiseaseController diseaseController = Get.put(DiseaseController());
  Utils _utils = Utils();
  final FocusNode _pinCodeFocus = FocusNode();
  final FocusNode _societyNameFocus = FocusNode();
  final FocusNode _companyNameFocus = FocusNode();
  final FocusNode _addressFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _mobileNoFocus = FocusNode();
  @override
  void initState() {
    super.initState();
    // Initialize form for Edit mode
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (widget.from == "Edit") {
        diseaseController.viewDiseaseCall(widget.diseaseId ?? "");
        diseaseController.diseaseNameController.text = widget.diseaseName ?? "";
        diseaseController.remarksController.text = widget.remarks ?? "";
      } else {
        diseaseController.diseaseNameController.clear();
        diseaseController.remarksController.clear();
      }
      // Fetch state list
      // customerController.getStateListData("1", "");
    });
  }

  @override
  void dispose() {
    _pinCodeFocus.dispose();
    _societyNameFocus.dispose();
    _companyNameFocus.dispose();
    _addressFocus.dispose();
    _emailFocus.dispose();
    _mobileNoFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Scaffold(
        backgroundColor: AppColors.grey1,
        appBar: AppBar(
          backgroundColor: AppColors.appColor,
          centerTitle: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
          ),
          leading: IconButton(
            onPressed: () {
              Get.to(diseaseListScreem());
            },
            icon: Icon(Icons.arrow_back_ios),
          ),
          title: Text(
            widget.from == "Add" ? 'Add Disease' : 'Edit Disease',
            style: TextStyle(
              color: AppColors.white,
              fontFamily: "roboto",
              fontWeight: FontWeight.bold,
              fontSize: Get.width / AppFontsSize.appHeaderTextSize,
            ),
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Container(
                margin: EdgeInsets.only(
                  left: Get.width / 20,
                  bottom: Get.width / 10,
                  top: Get.width / 28,
                  right: Get.width / 20,
                ),
                child: Column(
                  children: [
                    privateCustomerView(),
                    SizedBox(height: Get.width / 25),
                    Container(
                      width: Get.width / 2,
                      decoration: BoxDecoration(
                        color: AppColors.appColor,
                        borderRadius: BorderRadius.circular(Get.width / 30),
                      ),
                      child: TextButton(
                        onPressed: () {
                          savePrivateCustomer();
                        },
                        // onPressed: () async {
                        //   if (_visitController.selectCustomerName.isEmpty) {
                        //     Get.snackbar('Alert', 'Please Select Party Name',
                        //         mainButton: TextButton(
                        //           onPressed: () => Get.back(),
                        //           child: Text('Close', style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold)),
                        //         ),
                        //         icon: Icon(Icons.notification_add, color: AppColors.white),
                        //         colorText: AppColors.white,
                        //         backgroundColor: Colors.red);
                        //   } else if (_paymentController.paymentDateController.text.trim().isEmpty) {
                        //     Get.snackbar('Alert', 'Please Enter Receipt Date',
                        //         mainButton: TextButton(
                        //           onPressed: () => Get.back(),
                        //           child: Text('Close', style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold)),
                        //         ),
                        //         icon: Icon(Icons.notification_add, color: AppColors.white),
                        //         colorText: AppColors.white,
                        //         backgroundColor: Colors.red);
                        //   } else if (_paymentController.amountController.text.trim().isEmpty) {
                        //     Get.snackbar('Alert', 'Please Enter Amount',
                        //         mainButton: TextButton(
                        //           onPressed: () => Get.back(),
                        //           child: Text('Close', style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold)),
                        //         ),
                        //         icon: Icon(Icons.notification_add, color: AppColors.white),
                        //         colorText: AppColors.white,
                        //         backgroundColor: Colors.red);
                        //   } else {
                        //     var connectivityResult = await Connectivity().checkConnectivity();
                        //     if (connectivityResult == ConnectivityResult.none) {
                        //       Get.snackbar('Alert', 'Please check your internet connection.',
                        //           mainButton: TextButton(
                        //             onPressed: () => Get.back(),
                        //             child: Text('Close', style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold)),
                        //           ),
                        //           icon: Icon(Icons.notification_add, color: AppColors.white),
                        //           colorText: AppColors.white,
                        //           backgroundColor: Colors.red);
                        //     } else {
                        //       PaymentDetailsAddModel paymentDetails = PaymentDetailsAddModel(
                        //         widget.PaymentCollectionID ?? "0",
                        //         _visitController.selectCustomerID.toString(),
                        //         _paymentController.PaymentReceiptNoController.text.toString(),
                        //         DateFormat('yyyy/MM/dd').format(DateTime.parse(
                        //             DateFormat('dd/MM/yyyy').parse(_paymentController.paymentDateController.text).toString())),
                        //         _paymentController.amountController.text.toString(),
                        //         GetStorage().read("paymentStatusId").toString(),
                        //         _paymentController.remarksController.text.toString(),
                        //         GetStorage().read("CreatedBy").toString(),
                        //         DateFormat('yyyy/MM/dd').format(DateTime.now()),
                        //         getFinancialYear(),
                        //         _paymentController.selectedFile,
                        //       );
                        //
                        //       if (widget.from == "Edit") {
                        //        Get.to(AddPaymentScreen(
                        //          from: "Edit",
                        //          PaymentCollectionID: widget.PaymentCollectionID,
                        //
                        //        ));
                        //       } else {
                        //         _paymentController.addPaymentEntryCall(paymentDetails);
                        //       }
                        //     }
                        //   }
                        // },
                        child: Text(
                          "SUBMIT",
                          style: TextStyle(
                            color: AppColors.white,
                            fontFamily: "roboto",
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Obx(() => _paymentController.isLoading1.value
            //     ? displayLoader()
            //     : Container()),
          ],
        ),
      ),
    );
  }

  Widget privateCustomerView() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Disease Name")],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          focusNode: _companyNameFocus,
          controller: diseaseController.diseaseNameController,
          hintText: "Disease Name",
          onSubmitted: (_) {
            FocusScope.of(context).requestFocus(_societyNameFocus);
          },
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Remarks")],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          focusNode: _societyNameFocus,
          controller: diseaseController.remarksController,
          hintText: "Remarks",
          onSubmitted: (_) {
            FocusScope.of(context).requestFocus(_addressFocus);
          },
          textInputAction: TextInputAction.next,
        ),
      ],
    );
  }
  void savePrivateCustomer() async {
    String name = diseaseController.diseaseNameController.text.trim();
    String remark = diseaseController.remarksController.text.trim();

    if (name.isEmpty) {
      Get.snackbar("Alert", "Please enter Disease Name",
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    if (widget.from == "Edit") {
      // ------------------- EDIT -------------------
      diseaseController.editDiseaseCall(
        widget.diseaseId ?? "0",
        name,
        remark,
        "1",
        GetStorage().read("name").toString(),
      );
    } else {
      // ------------------- ADD -------------------
      diseaseController.addDiseaseCall(
        "0",
        name,
        remark,
        "1",
        GetStorage().read("name").toString(),
        "Add",
      );
    }
  }

}
