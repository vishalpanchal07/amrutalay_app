import 'package:amrutalay/common/utils.dart';
import 'package:amrutalay/ui/patient/patientList_Screen.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../controller/patient_Controller.dart';

class addPatientScreen extends StatefulWidget {
  String? from;
  String? patientId;
  String? patientName;
  String? mobileNo;
  String? cityID;
  String? stateID;
  String? gender;
  String? email;

  addPatientScreen({
    super.key,
    this.from,
    this.patientId,
    this.patientName,
    this.mobileNo,
    this.cityID,
    this.stateID,
    this.gender,
    this.email,
  });

  @override
  State<addPatientScreen> createState() => _addPatientScreenState();
}

class _addPatientScreenState extends State<addPatientScreen> {
  PatientController patientController = Get.put(PatientController());

  Utils _utils = Utils();
  final FocusNode _patientFocus = FocusNode();
  final FocusNode _mobileFocus = FocusNode();
  final FocusNode _addressFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _mobileNoFocus = FocusNode();
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (widget.from == "Edit") {
        patientController.viewPatientCall(widget.patientId!);
        patientController.patientNameController.text = widget.patientName!;
        patientController.mobileNoController.text = widget.mobileNo!;
        patientController.emailController.text = widget.email!;
        patientController.selectedStateID.value = widget.stateID!;
        patientController.selectedCityID.value = widget.cityID!;
        patientController.genderStatus.value = widget.gender!;

        // patientController.genderStatusId =
        // patientController.genderModeMap[patientController.genderStatus.value]!;
      } else {
        // ADD MODE DEFAULTS
        patientController.patientNameController.clear();
        patientController.mobileNoController.clear();
        patientController.emailController.clear();

        patientController.selectedState.value = "Select State";
        patientController.selectedCity.value = "Select City";
        patientController.selectedStateID.value = "";
        patientController.selectedCityID.value = "";
        patientController.genderStatus.value = "Male";
        patientController.genderStatusId = "1";

        // ONLY THIS CALL IS NEEDED
        patientController.getStateListData();
      }
    });
  }


  @override
  void dispose() {
    _patientFocus.dispose();
    _mobileFocus.dispose();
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
              Get.to(patientListScreen());
            },
            icon: Icon(Icons.arrow_back_ios),
          ),
          title: Text(
            widget.from == "Add" ? 'Add Patient' : 'Edit Patient',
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
            Column(
                children: [
                  // ---------------- ADD MODE ----------------
                  if (widget.from == "Add")
                    Expanded(
                      child: Obx(() {
                        if (patientController.isLoading2.value || patientController.isLoading3.value) {
                          return displayLoader();
                        } else {
                          return SingleChildScrollView(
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

                                  // ---- SUBMIT BUTTON ----
                                  Container(
                                    width: Get.width / 2,
                                    decoration: BoxDecoration(
                                      color: AppColors.appColor,
                                      borderRadius: BorderRadius.circular(Get.width / 30),
                                    ),
                                    child: TextButton(
                                      onPressed: () {
                                        savePatient();
                                      },
                                      child: Text(
                                        "SUBMIT",
                                        style: TextStyle(
                                          color: AppColors.white,
                                          fontFamily: "roboto",
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: Get.width / 10),
                                ],
                              ),
                            ),
                          );
                        }
                      }),
                    )

                  // ---------------- EDIT MODE ----------------
                  else
                    Expanded(
                      child: Obx(() {
                        if (patientController.isLoading2.value || patientController.isLoading3.value) {
                          return displayLoader();
                        } else {
                          return SingleChildScrollView(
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

                                  // ---- UPDATE BUTTON ----
                                  Container(
                                    width: Get.width / 2,
                                    decoration: BoxDecoration(
                                      color: AppColors.appColor,
                                      borderRadius: BorderRadius.circular(Get.width / 30),
                                    ),
                                    child: TextButton(
                                      onPressed: () {
                                        savePatient(); // Or call update method separately
                                      },
                                      child: Text(
                                        "UPDATE",
                                        style: TextStyle(
                                          color: AppColors.white,
                                          fontFamily: "roboto",
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: Get.width / 10),
                                ],
                              ),
                            ),
                          );
                        }
                      }),
                    ),
                ]

            ),
            Obx(
              () =>
                  patientController.isLoading2.value ||
                      patientController.isLoading3.value
                  ? displayLoader()
                  : Container(),
            ),
          ],
        ),
      ),
    );
  }

  Widget privateCustomerView() {
    return Column(
      children: [
        if(widget.from == "Edit")
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("UniquePatientId")],
        ),
        SizedBox(height: Get.width / 25),
        if(widget.from == "Edit")
        _utils.buildTextField(
          readOnly: true,
          controller: patientController.uniqueIdController,
          hintText: "Unique ID",
        ),
        if(widget.from == "Edit")
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Patient Name")],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          focusNode: _patientFocus,
          controller: patientController.patientNameController,
          hintText: "Patient Name",
          onSubmitted: (_) {
            FocusScope.of(context).requestFocus(_mobileFocus);
          },
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Mobile No")],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          focusNode: _mobileFocus,
          controller: patientController.mobileNoController,
          hintText: "Mobile No",
          onSubmitted: (_) {
            FocusScope.of(context).requestFocus(_emailFocus);
          },
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Email")],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          focusNode: _emailFocus,
          controller: patientController.emailController,
          hintText: "Email",
          onSubmitted: (_) {
            FocusScope.of(context).unfocus();
          },
          textInputAction: TextInputAction.next,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("State")],
        ),
        SizedBox(height: Get.width / 28),
        Row(
          children: [
            Expanded(
              child: DropdownSearch<String>(
                items: patientController.stateList
                    .map((state) => state.data!.first.stateName!)
                    .toList(),
                popupProps: PopupProps.menu(
                  showSearchBox: true,
                  fit: FlexFit.loose,
                ),
                dropdownDecoratorProps: DropDownDecoratorProps(
                  dropdownSearchDecoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.all(Get.width / 20),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.transparent),
                      borderRadius: BorderRadius.circular(Get.width / 28),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Colors.transparent,
                      ),
                      borderRadius: BorderRadius.circular(Get.width / 28),
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.transparent),
                      borderRadius: BorderRadius.circular(Get.width / 28),
                    ),
                  ),
                  baseStyle: TextStyle(
                    color:
                        patientController.selectedState.value == "Select State"
                        ? AppColors.grey
                        : AppColors.black,
                  ),
                ),
                onChanged: (value) {
                  patientController.selectedStateID.value = patientController
                      .stateList
                      .firstWhere(
                        (state) => state.data!.first.stateName == value,
                      )
                      .data!
                      .first
                      .stateID!
                      .toString();

                  print(
                    "selectedStateID + ${patientController.selectedStateID}",
                  );

                  patientController.selectedState.value = patientController
                      .stateList
                      .firstWhere(
                        (state) => state.data!.first.stateName == value,
                      )
                      .data!
                      .first
                      .stateName!;

                  patientController.getCityListData(
                    patientController.selectedStateID.toString(),
                  );

                  patientController.selectedCity.value = "Select City";
                  patientController.selectedCityID.value = "";
                  //   FocusScope.of(context).requestFocus(_cityFocus);
                },
                selectedItem: patientController.selectedState.value,
                itemAsString: (item) => item,
              ),
            ),
          ],
        ),
        SizedBox(height: Get.width / 28),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("City")],
        ),
        SizedBox(height: Get.width / 28),
        Row(
          children: [
            Expanded(
              child: DropdownSearch<String>(
                items: patientController.cityList
                    .map((city) => city.data!.first.cityName!)
                    .toList(),
                popupProps: PopupProps.menu(
                  showSearchBox: true,
                  fit: FlexFit.loose,
                ),
                dropdownDecoratorProps: DropDownDecoratorProps(
                  dropdownSearchDecoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.all(Get.width / 20),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.transparent),
                      borderRadius: BorderRadius.circular(Get.width / 28),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Colors.transparent,
                      ),
                      borderRadius: BorderRadius.circular(Get.width / 28),
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.transparent),
                      borderRadius: BorderRadius.circular(Get.width / 28),
                    ),
                  ),
                  baseStyle: TextStyle(
                    color: patientController.selectedCity.value == "Select City"
                        ? AppColors.grey
                        : AppColors.black,
                  ),
                ),
                onChanged: (value) {
                  patientController.selectedCityID.value = patientController
                      .cityList
                      .firstWhere((city) => city.data!.first.cityName == value)
                      .data!
                      .first
                      .cityID!
                      .toString();

                  print("selectedCityID + ${patientController.selectedCityID}");
                  //   FocusScope.of(context).requestFocus(_mobileFocus);

                  patientController.selectedCity.value = patientController
                      .cityList
                      .firstWhere((city) => city.data!.first.cityName == value)
                      .data!
                      .first
                      .cityName!;
                },

                selectedItem: patientController.selectedCity.value,
                itemAsString: (item) => item,
              ),
            ),
          ],
        ),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Gender")],
        ),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                child:
                // DropdownSearch<String>(
                //   items: patientController.genderModeList,
                //   popupProps: PopupProps.menu(
                //     showSearchBox: true,
                //     fit: FlexFit.loose,
                //   ),
                //   dropdownDecoratorProps: DropDownDecoratorProps(
                //     dropdownSearchDecoration: InputDecoration(
                //       fillColor: AppColors.white,
                //       filled: true,
                //       contentPadding: EdgeInsets.all(
                //         MediaQuery.sizeOf(context).width / 20,
                //       ),
                //       focusedBorder: OutlineInputBorder(
                //         borderSide: BorderSide(color: AppColors.white),
                //         borderRadius: BorderRadius.circular(
                //           MediaQuery.sizeOf(context).width / 28,
                //         ),
                //       ),
                //       enabledBorder: OutlineInputBorder(
                //         borderSide: BorderSide(
                //           width: 1,
                //           color: AppColors.white,
                //         ),
                //         borderRadius: BorderRadius.circular(
                //           MediaQuery.sizeOf(context).width / 28,
                //         ),
                //       ),
                //       border: OutlineInputBorder(
                //         borderSide: BorderSide(color: AppColors.white),
                //         borderRadius: BorderRadius.circular(
                //           MediaQuery.sizeOf(context).width / 28,
                //         ),
                //       ),
                //     ),
                //   ),
                //   onChanged: (value) {
                //     setState(() {
                //       //    FocusScope.of(context).requestFocus(_remarksFocus);
                //       patientController.genderStatus.value = value ?? "Male";
                //       patientController.genderStatusId = patientController
                //           .genderModeMap[patientController.genderStatus.value]!;
                //       GetStorage().write(
                //         "genderStatus",
                //         patientController.genderStatus.value,
                //       );
                //       GetStorage().write(
                //         "genderStatusId",
                //         patientController.genderStatusId.toString(),
                //       );
                //       print(
                //         "Selected genderStatus: ${patientController.genderStatus.value}",
                //       );
                //       print(
                //         "Selected genderStatusId: ${patientController.genderStatusId}",
                //       );
                //     });
                //   },
                //   selectedItem: GetStorage().read("genderStatus"),
                //   itemAsString: (item) => item,
                // ),
                DropdownSearch<String>(
                  items: patientController.genderModeList,
                  selectedItem: patientController.genderStatus.value,   // <-- FIXED
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    fit: FlexFit.loose,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      fillColor: AppColors.white,
                      filled: true,
                      contentPadding: EdgeInsets.all(MediaQuery.sizeOf(context).width / 20),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.white),
                        borderRadius: BorderRadius.circular(MediaQuery.sizeOf(context).width / 28),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(width: 1, color: AppColors.white),
                        borderRadius: BorderRadius.circular(MediaQuery.sizeOf(context).width / 28),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.white),
                        borderRadius: BorderRadius.circular(MediaQuery.sizeOf(context).width / 28),
                      ),
                    ),
                  ),
                  onChanged: (value) {
                    patientController.genderStatus.value = value ?? "Male";
                    patientController.genderStatusId =
                    patientController.genderModeMap[patientController.genderStatus.value]!;
                  },
                )

              ),
            ),
          ],
        ),


      ],
    );
  }

  void savePatient() async {
    String patientName = patientController.patientNameController.text.trim();
    String mobileNo = patientController.mobileNoController.text.trim();
    String email = patientController.emailController.text.trim();
    String stateID = patientController.selectedStateID.value;
    String cityID = patientController.selectedCityID.value;
    String gender = patientController.genderStatusId.toString();
    String createdBy = GetStorage().read("name").toString();

    if (patientName.isEmpty) {
      Get.snackbar(
        "Alert",
        "Please enter Patient Name",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (mobileNo.isEmpty) {
      Get.snackbar(
        "Alert",
        "Please enter Mobile Number",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (stateID.isEmpty || stateID == "Select State") {
      Get.snackbar(
        "Alert",
        "Please select State",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (cityID.isEmpty || cityID == "Select City") {
      Get.snackbar(
        "Alert",
        "Please select City",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (widget.from == "Edit") {
      // ------------------- EDIT -------------------
      patientController.editPatientCall(
        widget.patientId ?? "0",
        patientName,
        mobileNo,
        email,
        cityID,
        stateID,
        gender,
        "1",
        createdBy,
        "Edit",
      );
    } else {
      // ------------------- ADD -------------------
      patientController.addPatientCall(
        "0",
        patientName,
        mobileNo,
        email,
        cityID,
        stateID,
        gender,
        "1",
        createdBy,
        "Add",
      );
    }
  }
}
