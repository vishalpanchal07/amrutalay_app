import 'package:amrutalay/controller/lead_FollowUp_Controller.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../controller/add_follow_up_controller.dart';
import '../../controller/timer_controller.dart';

class addLeadFollowUp extends StatefulWidget {
  String? leadFollowUpID;
  String? leadID;
  String? leadNo;
  String? patientName;
  String? diseaseName;
  String? followupDetails;
  String? personName;
  String? nextFollowupVisitDate;
  String? crBy;
  String? status;
  String? followUpNo;
  String? followupDate;
  String? from;

  addLeadFollowUp({
    this.leadFollowUpID,
    this.leadID,
    this.leadNo,
    this.patientName,
    this.diseaseName,
    this.followupDetails,
    this.personName,
    this.nextFollowupVisitDate,
    this.crBy,
    this.status,
    this.followUpNo,
    this.followupDate,
    this.from,
    Key? key,
  }) : super(key: key);

  @override
  State<addLeadFollowUp> createState() => _addLeadFollowUpState();
}

class _addLeadFollowUpState extends State<addLeadFollowUp> {
  LeadFollowUpController _addFollowUpController =
      Get.put(LeadFollowUpController());
  final TimerController timerController = Get.find<TimerController>();

  DateTime? selectedDate;
  DateTime? selectedDate1;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.from == "Add") {
        _addFollowUpController.nextFollowupController.text = DateFormat(
          'dd/MM/yyyy',
        ).format(DateTime.now());
        _addFollowUpController.followupDateController.text = DateFormat(
          'dd/MM/yyyy',
        ).format(DateTime.now());
        print("visitID + ${widget.leadID.toString()}");
        _addFollowUpController.followupDetailsController.clear();
        _addFollowUpController.personNameController.clear();
        _addFollowUpController.selectedValue = "RUNNING";
        _addFollowUpController.personNameController.text =
            GetStorage().read('name') ?? "";


      } else {
        _addFollowUpController.viewPatientCall(widget.leadFollowUpID.toString());

      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey1,
      appBar: AppBar(
        backgroundColor: AppColors.appColor,
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        ),
        title: Text(
          widget.from == "Add" ? 'Create Lead Follow Up' : 'Edit Lead Follow Up',
          style: TextStyle(
            color: AppColors.white,
            fontFamily: "roboto",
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "PersonName",
                        style: TextStyle(
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: Get.width / AppFontsSize.appRegularTextSize,
                          fontFamily: "roboto",
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: Get.width / 25),
                  Container(
                    child: TextFormField(
                      controller: _addFollowUpController.personNameController,
                      readOnly: true,
                      decoration: InputDecoration(
                        hintText: 'PersonName',
                        hintStyle: TextStyle(
                          color: AppColors.grey,
                          fontFamily: "roboto",
                          fontSize: Get.width / AppFontsSize.appRegularTextSize,
                        ),
                        contentPadding: EdgeInsets.all(Get.width / 20),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            color: AppColors.border,
                          ),
                          borderRadius: BorderRadius.circular(Get.width / 32),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            color: AppColors.appColor,
                          ),
                          borderRadius: BorderRadius.circular(Get.width / 32),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: Get.width / 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "FollowupDetails",
                        style: TextStyle(
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: Get.width / AppFontsSize.appRegularTextSize,
                          fontFamily: "roboto",
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: Get.width / 25),
                  Container(
                    child: TextFormField(
                      controller: _addFollowUpController.followupDetailsController,
                      decoration: InputDecoration(
                        hintText: 'FollowupDetails',
                        hintStyle: TextStyle(
                          color: AppColors.grey,
                          fontFamily: "roboto",
                          fontSize: Get.width / AppFontsSize.appRegularTextSize,
                        ),
                        contentPadding: EdgeInsets.all(Get.width / 20),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            color: AppColors.border,
                          ),
                          borderRadius: BorderRadius.circular(Get.width / 32),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            color: AppColors.appColor,
                          ),
                          borderRadius: BorderRadius.circular(Get.width / 32),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: Get.width / 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Follow Visit Date",
                        style: TextStyle(
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: Get.width / AppFontsSize.appRegularTextSize,
                          fontFamily: "roboto",
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: Get.width / 25),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller:
                          _addFollowUpController.followupDateController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: AppColors.grey1,
                            hintText: "Follow Visit Date",
                            hintStyle: TextStyle(
                              color: AppColors.grey,
                              fontFamily: "roboto",
                              fontSize:
                              Get.width / AppFontsSize.appRegularTextSize,
                            ),
                            contentPadding: EdgeInsets.all(Get.width / 24),
                            suffixIcon: Icon(
                              Icons.arrow_drop_down,
                              color: AppColors.appColor,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1,
                                color: AppColors.border,
                              ),
                              borderRadius: BorderRadius.circular(
                                Get.width / 32,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1,
                                color: AppColors.appColor,
                              ),
                              borderRadius: BorderRadius.circular(
                                Get.width / 32,
                              ),
                            ),
                          ),
                          onTap: () {
                            _followUpDate(context);
                          },
                          readOnly: true,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: Get.width / 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Next Follow Visit Date",
                        style: TextStyle(
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: Get.width / AppFontsSize.appRegularTextSize,
                          fontFamily: "roboto",
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: Get.width / 25),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller:
                              _addFollowUpController.nextFollowupController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: AppColors.grey1,
                            hintText: "NextFollowupDate",
                            hintStyle: TextStyle(
                              color: AppColors.grey,
                              fontFamily: "roboto",
                              fontSize:
                                  Get.width / AppFontsSize.appRegularTextSize,
                            ),
                            contentPadding: EdgeInsets.all(Get.width / 24),
                            suffixIcon: Icon(
                              Icons.arrow_drop_down,
                              color: AppColors.appColor,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1,
                                color: AppColors.border,
                              ),
                              borderRadius: BorderRadius.circular(
                                Get.width / 32,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1,
                                color: AppColors.appColor,
                              ),
                              borderRadius: BorderRadius.circular(
                                Get.width / 32,
                              ),
                            ),
                          ),
                          onTap: () {
                            _nextFollowUpDate(context);
                          },
                          readOnly: true,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: Get.width / 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Status",
                        style: TextStyle(
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: Get.width / AppFontsSize.appRegularTextSize,
                          fontFamily: "roboto",
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: Get.width / 25),
                  Container(
                    padding: EdgeInsets.all(Get.width / 55),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.border, // Border color
                        width: 0.8, // Border width
                      ),
                      borderRadius: BorderRadius.circular(Get.width / 35),
                    ),
                    child: DropdownSearch<String>(
                      items: _addFollowUpController.dropdownValues,
                      popupProps: PopupProps.menu(
                        showSearchBox: true,
                        fit: FlexFit.loose,
                      ),
                      dropdownButtonProps:
                          DropdownButtonProps(), // Correct property
                      dropdownDecoratorProps: DropDownDecoratorProps(
                        // Correct property
                        baseStyle: TextStyle(
                          color: AppColors.black,
                          fontFamily: "roboto",
                          fontSize: Get.width / AppFontsSize.appRegularTextSize,
                        ),
                        dropdownSearchDecoration: InputDecoration(
                          border: InputBorder.none,
                        ),
                      ),
                      onChanged: (String? newValue) {
                        setState(() {
                          _addFollowUpController.selectedValue = newValue!;
                        });
                      },
                      selectedItem: _addFollowUpController.selectedValue,
                    ),
                  ),
                  SizedBox(height: Get.width / 25),
                  Container(
                    width: Get.width / 2,
                    decoration: BoxDecoration(
                      color: AppColors.appColor,
                      borderRadius: BorderRadius.circular(Get.width / 30),
                    ),
                    child: TextButton(
                      onPressed: () async {
                        print("from = ${widget.from.toString()}");
                        if (widget.from == "Add") {
                          if (_addFollowUpController.personNameController.text
                              .trim()
                              .isEmpty) {
                            Get.snackbar(
                              'Alert',
                              'Please enter PersonName',
                              colorText: AppColors.white,
                              backgroundColor: Colors.red,
                            );
                          } else if (_addFollowUpController
                              .followupDetailsController
                              .text
                              .trim()
                              .isEmpty) {
                            Get.snackbar(
                              'Alert',
                              'Please enter FollowUpDetails',
                              colorText: AppColors.white,
                              backgroundColor: Colors.red,
                            );
                          } else if (_addFollowUpController
                              .nextFollowupController
                              .text
                              .trim()
                              .isEmpty) {
                            Get.snackbar(
                              'Alert',
                              'Please enter Next Follow Visit Date',
                              colorText: AppColors.white,
                              backgroundColor: Colors.red,
                            );
                          } else if (_addFollowUpController.selectedValue.toString().isEmpty) {
                            Get.snackbar(
                              'Alert',
                              'Please Select Value',
                              colorText: AppColors.white,
                              backgroundColor: Colors.red,
                            );
                          } else {
                            var connectivityResult = await (Connectivity()
                                .checkConnectivity());
                            if (connectivityResult == ConnectivityResult.none) {
                              Get.snackbar(
                                'Alert',
                                'Please check your internet connection.',
                                colorText: AppColors.white,
                                backgroundColor: Colors.red,
                              );
                            } else {
                              _addFollowUpController.addLeadFollowCall(
                                widget.leadFollowUpID ?? "0",
                               GetStorage().read("LeadID").toString(), // widget.leadID.toString(),
                                GetStorage().read("LeadNo").toString(),//widget.leadNo.toString(),
                                GetStorage().read("PatientName").toString(),// widget.patientName.toString(),
                                GetStorage().read("Disease").toString(),// widget.diseaseName.toString(),
                                _addFollowUpController.followupDetailsController.text.trim().toString(),
                                _addFollowUpController.personNameController.text.trim().toString(),
                                _addFollowUpController.nextFollowupController.text.trim().toString(),
                                GetStorage().read("name").toString(),//widget.crBy.toString(),
                                _addFollowUpController.selectedValue.toString(),
                              "0", // widget.followUpNo.toString(),
                                  _addFollowUpController.followupDateController.text.trim().toString(), // widget.followupDate.toString(),
                                widget.from.toString(),
                              );

                            }
                          }
                        } else if (widget.from == "Edit") {
                          if (_addFollowUpController.personNameController.text
                              .trim()
                              .isEmpty) {
                            Get.snackbar(
                              'Alert',
                              'Please enter PersonName',
                              colorText: AppColors.white,
                              backgroundColor: Colors.red,
                            );
                          } else if (_addFollowUpController
                              .followupDetailsController
                              .text
                              .trim()
                              .isEmpty) {
                            Get.snackbar(
                              'Alert',
                              'Please enter FollowUpDetails',
                              colorText: AppColors.white,
                              backgroundColor: Colors.red,
                            );
                          } else if (_addFollowUpController
                              .nextFollowupController
                              .text
                              .trim()
                              .isEmpty) {
                            Get.snackbar(
                              'Alert',
                              'Please enter Next Follow Visit Date',
                              colorText: AppColors.white,
                              backgroundColor: Colors.red,
                            );
                          } else if (_addFollowUpController.selectedValue.toString().isEmpty) {
                            Get.snackbar(
                              'Alert',
                              'Please Select Value',
                              colorText: AppColors.white,
                              backgroundColor: Colors.red,
                            );
                          } else {
                            var connectivityResult = await (Connectivity()
                                .checkConnectivity());
                            if (connectivityResult == ConnectivityResult.none) {
                              Get.snackbar(
                                'Alert',
                                'Please check your internet connection.',
                                colorText: AppColors.white,
                                backgroundColor: Colors.red,
                              );
                            } else {
                              _addFollowUpController.editFollowUpListCall(
                                widget.leadFollowUpID.toString(),
                                GetStorage().read("LeadID").toString(), // widget.leadID.toString(),
                                GetStorage().read("LeadNo").toString(),//widget.leadNo.toString(),
                                GetStorage().read("PatientName").toString(),// widget.patientName.toString(),
                                GetStorage().read("Disease").toString(),// widget.diseaseName.toString(),
                                _addFollowUpController.followupDetailsController.text.trim().toString(),
                                _addFollowUpController.personNameController.text.trim().toString(),
                                _addFollowUpController.nextFollowupController.text.trim().toString(),
                                widget.crBy.toString(),
                                _addFollowUpController.selectedValue.toString(),
                                "0", // widget.followUpNo.toString(),
                                _addFollowUpController.followupDateController.text.trim().toString(), // widget.followupDate.toString(),
                                widget.from.toString(),
                              );

                            }
                          }
                        }
                      },
                      child: Text(
                        "SAVE",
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
          Obx(
            () => _addFollowUpController.isLoading.value ||
                _addFollowUpController.isLoading2.value ||
              _addFollowUpController.isLoading4.value
                ? displayLoader()
                : Container(),
          ),
        ],
      ),
    );
  }

  Future<void> _nextFollowUpDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
        _addFollowUpController.nextFollowupController.text = DateFormat(
          'dd/MM/yyyy',
        ).format(selectedDate!);
      });
    }
  }

  Future<void> _followUpDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate1 ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (picked != null && picked != selectedDate1) {
      setState(() {
        selectedDate1 = picked;
        _addFollowUpController.followupDateController.text = DateFormat(
          'dd/MM/yyyy',
        ).format(selectedDate1!);
      });
    }
  }
}
