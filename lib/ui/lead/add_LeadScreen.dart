import 'package:amrutalay/controller/disease_Controller.dart';
import 'package:amrutalay/controller/lead_Controller.dart';
import 'package:amrutalay/ui/lead/leadList_Screen.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../common/utils.dart';
import '../../controller/patient_Controller.dart';

class addLeadScreen extends StatefulWidget {
  String? from;
  String? leadNo;
  String? leadDate;
  String? leadId;
  String? patientName;
  String? mobileNo;
  String? cityID;
  String? stateID;
  String? dateofBirth;
  String? centreName;
  String? email;
  String? status;
  String? referenceName;
  String? referenceNo;

  addLeadScreen({
    super.key,
    this.from,
    this.leadNo,
    this.leadDate,
    this.leadId,
    this.patientName,
    this.mobileNo,
    this.cityID,
    this.stateID,
    this.dateofBirth,
    this.centreName,
    this.email,
    this.status,
    this.referenceName,
    this.referenceNo,
  });

  @override
  State<addLeadScreen> createState() => _addLeadScreenState();
}

class _addLeadScreenState extends State<addLeadScreen> {
  LeadController leadController = Get.put(LeadController());
  PatientController patientController = Get.put(PatientController());
  DiseaseController diseaseController = Get.put(DiseaseController());

  Utils _utils = Utils();
  final FocusNode _patientFocus = FocusNode();
  final FocusNode _referenceNameFocus = FocusNode();
  final FocusNode _referenceNoFocus = FocusNode();
  final FocusNode _altMobileFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _alternateFocus = FocusNode();
  final FocusNode _mobileNoFocus = FocusNode();
  final FocusNode _centreNameFocus = FocusNode();
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (widget.from == "Edit") {
        leadController.viewPatientCall(widget.leadId ?? "0");
        diseaseController.getAllDiseaseCall("");
      } else {
        patientController.getStateListData();
        patientController.getCityListData("");
        diseaseController.getAllDiseaseCall("");
        leadController.clearLead();
        leadController.leadDateController.text = DateFormat(
          'dd-MM-yyyy',
        ).format(DateTime.now());
      }
    });
  }

  @override
  void dispose() {
    _patientFocus.dispose();
    _referenceNameFocus.dispose();
    _referenceNoFocus.dispose();
    _altMobileFocus.dispose();
    _emailFocus.dispose();
    _alternateFocus.dispose();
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
              Get.to(leadListScreen());
            },
            icon: Icon(Icons.arrow_back_ios),
          ),
          title: Text(
            widget.from == "Add" ? 'Add Lead' : 'Edit Lead',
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
                      if (leadController.isLoading2.value ||
                          leadController.isLoading3.value) {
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
                                leadView(),
                                SizedBox(height: Get.width / 25),

                                // ---- SUBMIT BUTTON ----
                                Container(
                                  width: Get.width / 2,
                                  decoration: BoxDecoration(
                                    color: AppColors.appColor,
                                    borderRadius: BorderRadius.circular(
                                      Get.width / 30,
                                    ),
                                  ),
                                  child: TextButton(
                                    onPressed: () {
                                      saveLead();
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
                      if (leadController.isLoading2.value ||
                          leadController.isLoading3.value) {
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
                                leadView(),
                                SizedBox(height: Get.width / 25),

                                // ---- UPDATE BUTTON ----
                                Container(
                                  width: Get.width / 2,
                                  decoration: BoxDecoration(
                                    color: AppColors.appColor,
                                    borderRadius: BorderRadius.circular(
                                      Get.width / 30,
                                    ),
                                  ),
                                  child: TextButton(
                                    onPressed: () {
                                      saveLead();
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
              ],
            ),
            Obx(
              () =>
                  leadController.isLoading2.value ||
                      leadController.isLoading3.value
                  ? displayLoader()
                  : Container(),
            ),
          ],
        ),
      ),
    );
  }

  Widget leadView() {
    return Column(
      children: [
        if (widget.from == "Edit")
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [_utils.buildLabel("Lead No")],
          ),
        SizedBox(height: Get.width / 25),
        if (widget.from == "Edit")
          _utils.buildTextField(
            readOnly: true,
            controller: leadController.leadNoController,
            hintText: "Lead No",
          ),
        if (widget.from == "Edit") SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Lead Date")],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          readOnly: true,
          // onTap: () async {
          //   DateTime? pickedDate = await showDatePicker(
          //     context: context,
          //     initialDate: DateTime.now(),
          //     firstDate: DateTime.now(), // Block previous dates
          //     lastDate: DateTime(2101),
          //   );
          //   if (pickedDate != null) {
          //     leadController.leadDateController.text =
          //         DateFormat('dd-MM-yyyy').format(pickedDate);
          //   }
          // },
          onTap: () async {
            DateTime? pickedDate = await showDatePicker(
              context: context,
              initialDate: DateTime.now(), // Show today's date by default
              firstDate: DateTime(1900), // Allow all past dates
              lastDate: DateTime(2101),
            );

            if (pickedDate != null) {
              leadController.leadDateController.text = DateFormat(
                'dd-MM-yyyy',
              ).format(pickedDate);
            }
          },

          controller: leadController.leadDateController,
          hintText: "Date",
        ),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Patient Name")],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          focusNode: _patientFocus,
          controller: leadController.patientNameController,
          hintText: "Patient Name",
          onSubmitted: (_) {
            FocusScope.of(context).requestFocus(_mobileNoFocus);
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
          focusNode: _mobileNoFocus,
          controller: leadController.mobileNoController,
          hintText: "Mobile No",
          onSubmitted: (_) {
            FocusScope.of(context).requestFocus(_altMobileFocus);
          },
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Alternate Mobile No")],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          focusNode: _altMobileFocus,
          controller: leadController.alternateMobileNoController,
          hintText: "Alternate Mobile No",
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
          controller: leadController.emailController,
          hintText: "Email",
          onSubmitted: (_) {
            FocusScope.of(context).unfocus();
          },
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: Get.width / 25),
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
                    color: leadController.selectedState.value == "Select State"
                        ? AppColors.grey
                        : AppColors.black,
                  ),
                ),
                onChanged: (value) {
                  leadController.selectedStateID.value = patientController
                      .stateList
                      .firstWhere(
                        (state) => state.data!.first.stateName == value,
                      )
                      .data!
                      .first
                      .stateID!
                      .toString();

                  print("selectedStateID + ${leadController.selectedStateID}");

                  leadController.selectedState.value = patientController
                      .stateList
                      .firstWhere(
                        (state) => state.data!.first.stateName == value,
                      )
                      .data!
                      .first
                      .stateName!;

                  patientController.getCityListData(
                    leadController.selectedStateID.toString(),
                  );

                  /// Reset city
                  leadController.cityController.clear();
                  leadController.selectedCity.value = "Select City";
                  leadController.selectedCityID.value = "";
                  //   FocusScope.of(context).requestFocus(_cityFocus);
                },
                selectedItem: leadController.selectedState.value,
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

        Container(
          width: Get.width / 1.1,
          child: TypeAheadField<String>(
            suggestionsCallback: (pattern) async {
              await Future.delayed(Duration(milliseconds: 100));  // IMPORTANT
              /// Only cities of selected state
              return patientController.cityList
                  .expand((c) => c.data!)
                  .map((d) => d.cityName ?? '')
                  .where((s) => s.toLowerCase().contains(pattern.toLowerCase()))
                  .toList();
            },

            itemBuilder: (context, suggestion) {
              return ListTile(
                title: Text(
                  suggestion,
                  style: TextStyle(fontSize: Get.width / 28),
                ),
              );
            },

            onSelected: (suggestion) {
              leadController.cityController.text = suggestion;

              /// Bind CITY ID
              final selected = patientController.cityList
                  .expand((c) => c.data!)
                  .firstWhere((d) => d.cityName == suggestion);

              leadController.selectedCityID.value = selected.cityID.toString();

              print("Selected City Name: ${suggestion}");
              print(
                "Selected City ID  : ${leadController.selectedCityID.value}",
              );
            },

            builder: (context, textEditingController, focusNode) {
              return TextFormField(
                controller: leadController.cityController,
                focusNode: focusNode,
                decoration: InputDecoration(
                  filled: true,
                  hintText: "Select / Add City",
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 1, color: Colors.white),
                    borderRadius: BorderRadius.circular(Get.width / 28),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(Get.width / 28),
                  ),
                ),
                style: TextStyle(
                  fontSize: Get.width / 28,
                  fontWeight: FontWeight.bold,
                ),
              );
            },

            decorationBuilder: (context, suggestionsBox) {
              return Material(
                elevation: 4,
                borderRadius: BorderRadius.circular(Get.width / 28),
                child: suggestionsBox,
              );
            },

            hideOnEmpty: false,
            hideOnLoading: true,

            constraints: BoxConstraints(
              maxHeight: Get.height / 3.5,
              minWidth: Get.width / 8,
            ),
          ),
        ),
        // Row(
        //   children: [
        //     Expanded(
        //       child: DropdownSearch<String>(
        //         items: patientController.cityList
        //             .map((city) => city.data!.first.cityName!)
        //             .toList(),
        //         popupProps: PopupProps.menu(
        //           showSearchBox: true,
        //           fit: FlexFit.loose,
        //         ),
        //         dropdownDecoratorProps: DropDownDecoratorProps(
        //           dropdownSearchDecoration: InputDecoration(
        //             filled: true,
        //             fillColor: Colors.white,
        //             contentPadding: EdgeInsets.all(Get.width / 20),
        //             focusedBorder: OutlineInputBorder(
        //               borderSide: BorderSide(color: Colors.transparent),
        //               borderRadius: BorderRadius.circular(Get.width / 28),
        //             ),
        //             enabledBorder: OutlineInputBorder(
        //               borderSide: BorderSide(
        //                 width: 1,
        //                 color: Colors.transparent,
        //               ),
        //               borderRadius: BorderRadius.circular(Get.width / 28),
        //             ),
        //             border: OutlineInputBorder(
        //               borderSide: BorderSide(color: Colors.transparent),
        //               borderRadius: BorderRadius.circular(Get.width / 28),
        //             ),
        //           ),
        //           baseStyle: TextStyle(
        //             color: leadController.selectedCity.value == "Select City"
        //                 ? AppColors.grey
        //                 : AppColors.black,
        //           ),
        //         ),
        //         onChanged: (value) {
        //           leadController.selectedCityID.value = patientController
        //               .cityList
        //               .firstWhere((city) => city.data!.first.cityName == value)
        //               .data!
        //               .first
        //               .cityID!
        //               .toString();
        //
        //           print("selectedCityID + ${leadController.selectedCityID}");
        //           //   FocusScope.of(context).requestFocus(_mobileFocus);
        //
        //           leadController.selectedCity.value = patientController.cityList
        //               .firstWhere((city) => city.data!.first.cityName == value)
        //               .data!
        //               .first
        //               .cityName!;
        //         },
        //
        //         selectedItem: leadController.selectedCity.value,
        //         itemAsString: (item) => item,
        //       ),
        //     ),
        //   ],
        // ),

        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Date of Birth")],
        ),
        SizedBox(height: Get.width / 25),
        // _utils.buildTextField(
        //   readOnly: true,
        //   onTap: () async {
        //     FocusScope.of(context).requestFocus(_centreNameFocus);
        //     DateTime? pickedDate = await showDatePicker(
        //       context: context,
        //       initialDate: DateTime.now(),
        //       firstDate: DateTime.now(), // Block previous dates
        //       lastDate: DateTime(2101),
        //     );
        //     if (pickedDate != null) {
        //       leadController.dateofBirthController.text = DateFormat(
        //         'dd-MM-yyyy',
        //       ).format(pickedDate);
        //     }
        //   },
        //   controller: leadController.dateofBirthController,
        //   hintText: "Date of Birth",
        // ),
        _utils.buildTextField(
          readOnly: true,
          onTap: () async {
            DateTime initial = DateTime.now();

            // If already selected earlier (Edit Mode), show that date
            if (leadController.dateofBirthController.text.isNotEmpty) {
              initial = DateFormat(
                "dd-MM-yyyy",
              ).parse(leadController.dateofBirthController.text);
            }

            DateTime? pickedDate = await showDatePicker(
              context: context,
              initialDate: initial,
              firstDate: DateTime(1900), // Allow past dates
              lastDate: DateTime(2101),
            );

            if (pickedDate != null) {
              leadController.dateofBirthController.text = DateFormat(
                'dd-MM-yyyy',
              ).format(pickedDate);
            }
          },
          controller: leadController.dateofBirthController,
          hintText: "Date of Birth",
        ),

        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Centre Name")],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          focusNode: _centreNameFocus,
          controller: leadController.centreNameController,
          hintText: "Centre Name",
          onChanged: (value) {
            if (value.trim().isNotEmpty) {
              leadController.status.value = "Forwarded";
              leadController.statusId =
                  leadController.statusModeMap["Forwarded"]!;
            } else {
              // Optional: reset status if Centre Name is empty
              leadController.status.value = "Running";
              leadController.statusId =
                  leadController.statusModeMap["Running"]!;
            }
          },
          onSubmitted: (_) {
            FocusScope.of(context).requestFocus(_referenceNameFocus);
          },
          textInputAction: TextInputAction.next,
        ),


        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Reference Name")],
        ),

        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          focusNode: _referenceNameFocus,
          controller: leadController.referenceNameController,
          hintText: "Reference Name",
          onSubmitted: (_) {
            FocusScope.of(context).requestFocus(_referenceNoFocus);
          },
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Reference No")],
        ),

        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          focusNode: _referenceNoFocus,
          controller: leadController.referenceNoController,
          hintText: "Reference No",
          onSubmitted: (_) {
            FocusScope.of(context).unfocus();
          },
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: Get.width / 25),

        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Status")],
        ),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                child: DropdownSearch<String>(
                  items: leadController.statusList,
                  selectedItem: leadController.status.value, // <-- FIXED
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    fit: FlexFit.loose,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      fillColor: AppColors.white,
                      filled: true,
                      contentPadding: EdgeInsets.all(
                        MediaQuery.sizeOf(context).width / 20,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.white),
                        borderRadius: BorderRadius.circular(
                          MediaQuery.sizeOf(context).width / 28,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          width: 1,
                          color: AppColors.white,
                        ),
                        borderRadius: BorderRadius.circular(
                          MediaQuery.sizeOf(context).width / 28,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.white),
                        borderRadius: BorderRadius.circular(
                          MediaQuery.sizeOf(context).width / 28,
                        ),
                      ),
                    ),
                  ),
                  onChanged: (value) {
                    leadController.status.value = value ?? "Running";
                    leadController.statusId = leadController
                        .statusModeMap[leadController.status.value]!;
                  },
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Disease Name")],
        ),
        SizedBox(height: Get.width / 25),
        Container(
          width: Get.width / 1.1,
          child: TypeAheadField<String>(
            suggestionsCallback: (pattern) async {
              return diseaseController.getAllDiseaseList
                  .expand((b) => b.data!)
                  .map((d) => d.diseaseName ?? '')
                  .where((s) => s.toLowerCase().contains(pattern.toLowerCase()))
                  .toList();
            },
            itemBuilder: (context, suggestion) {
              return ListTile(
                title: Text(
                  suggestion,
                  style: TextStyle(fontSize: Get.width / 28),
                ),
              );
            },
            onSelected: (suggestion) {
              /// Bind Disease Name
              leadController.diseaseController.text = suggestion;

              /// 🔥 BIND DISEASE ID (IMPORTANT)
              var selected = diseaseController.getAllDiseaseList
                  .expand((b) => b.data!)
                  .firstWhere((d) => d.diseaseName == suggestion);

              leadController.selectedDiseaseID.value = selected.diseaseID
                  .toString();

              print("Disease Name: ${leadController.diseaseController.text}");
              print(
                "Selected DiseaseID: ${leadController.selectedDiseaseID.value}",
              );
            },
            builder: (context, textEditingController, focusNode) {
              textEditingController.text =
                  leadController.diseaseController.text;
              textEditingController.selection = TextSelection.fromPosition(
                TextPosition(offset: textEditingController.text.length),
              );

              return TextFormField(
                controller: leadController.diseaseController,
                focusNode: focusNode,
                decoration: InputDecoration(
                  filled: true,
                  hintText: "Disease Name",
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 1, color: Colors.white),
                    borderRadius: BorderRadius.circular(Get.width / 28),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(Get.width / 28),
                  ),
                ),
                style: TextStyle(
                  fontSize: Get.width / 28,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
            decorationBuilder: (context, suggestionsBox) {
              return Material(
                elevation: 4,
                borderRadius: BorderRadius.circular(Get.width / 28),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(Get.width / 28),
                  ),
                  child: suggestionsBox,
                ),
              );
            },
            hideOnEmpty: true,
            hideOnLoading: true,
            constraints: BoxConstraints(
              maxHeight: Get.height / 3.5,
              minWidth: Get.width / 8,
            ),
          ),
        ),

        SizedBox(height: 20),

        // ---------------- ADD / UPDATE BUTTON ----------------
        Obx(
          () => ElevatedButton(
            onPressed: () {
              if (leadController.diseaseController.text.isEmpty) {
                Get.snackbar(
                  "Error",
                  "Please select a disease",
                  backgroundColor: Colors.red.shade400,
                  colorText: Colors.white,
                );
                return; // Stop execution
              }
              if (leadController.isEditMode.value) {
                leadController.editLeadChild(
                  leadController.editSrNo.value,
                  leadController.diseaseController.text,
                  leadController.selectedDiseaseID.value, // ID is now correct
                );
              } else {
                leadController.addLeadChild(
                  leadController.diseaseController.text,
                  leadController.selectedDiseaseID.value, // ID is now correct
                );
                leadController.diseaseController.clear();
                leadController.selectedDiseaseID.value = "";
              }
            },
            child: Text(
              leadController.isEditMode.value
                  ? "Update Disease"
                  : "Add Disease",
            ),
          ),
        ),

        SizedBox(height: 20),

        Obx(
          () => Card(
            child: DataTable(
              columns: const [
                DataColumn(label: Text("SrNo")),
                DataColumn(label: Text("Disease")),
                DataColumn(label: Text("Action")),
              ],
              rows: leadController.leadChildList.map((item) {
                return DataRow(
                  cells: [
                    DataCell(Text(item.CoSrno ?? "")),
                    DataCell(Text(item.DiseaseName ?? "")),
                    DataCell(
                      Row(
                        children: [
                          /// EDIT
                          IconButton(
                            icon: Icon(Icons.edit, color: Colors.green),
                            onPressed: () {
                              leadController.isEditMode(true);
                              leadController.editSrNo.value = item.CoSrno ?? "";
                              leadController.diseaseController.text =
                                  item.DiseaseName ?? "";
                              leadController.selectedDiseaseID.value =
                                  item.DiseaseID ?? "";
                            },
                          ),

                          /// DELETE
                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              leadController.deleteLeadChild(item.CoSrno ?? "");
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  void saveLead() async {
    String patientName = leadController.patientNameController.text.trim();
    String mobileNo = leadController.mobileNoController.text.trim();
    String altMobileNo = leadController.alternateMobileNoController.text
        .trim(); // Optional, add if you have a field
    String email = leadController.emailController.text.trim();
    String stateID = leadController.selectedStateID.value;
    String cityID = leadController.selectedCityID.value;
    //  String cityID = leadController.cityController.text;
    String refName = leadController.referenceNameController.text
        .trim(); // Optional, add if you have a field
    String refNo = leadController.referenceNoController.text
        .trim(); // Optional, add if you have a field
    String status = leadController.statusId; // Use statusId
//    String city = leadController.selectedCity.value;
    String city = leadController.cityController.text;
    String dateOfBirth = leadController.dateofBirthController.text
        .trim(); // Optional, add if you have a field
    String centreName = leadController.centreNameController.text
        .trim(); // Optional, add if you have a field
    String createdBy = GetStorage().read("name").toString();
    String leadNo = "0"; // Optional, if auto-generated
    String leadDate = leadController.leadDateController.text
        .trim(); // Use current date
    // String leadDate = DateFormat("yyyy-MM-dd").format(DateTime.now()); // Use current date
    List<Map<String, dynamic>> leadChilds = []; // Optional child list

    // Validations
    // if (patientName.isEmpty) {
    //   Get.snackbar(
    //     "Alert",
    //     "Please enter Patient Name",
    //     backgroundColor: Colors.red,
    //     colorText: Colors.white,
    //   );
    //   return;
    // }

    if (mobileNo.isEmpty) {
      Get.snackbar(
        "Alert",
        "Please enter Mobile Number",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // if (stateID.isEmpty || stateID == "Select State") {
    //   Get.snackbar(
    //     "Alert",
    //     "Please select State",
    //     backgroundColor: Colors.red,
    //     colorText: Colors.white,
    //   );
    //   return;
    // }
    //
    // if (cityID.isEmpty || cityID == "Select City") {
    //   Get.snackbar(
    //     "Alert",
    //     "Please select City",
    //     backgroundColor: Colors.red,
    //     colorText: Colors.white,
    //   );
    //   return;
    // }

    if (widget.from == "Edit") {
      // ------------------- EDIT -------------------
      leadController.editLeadCall(
        widget.leadId ?? "0", // LeadID
        leadNo,
        leadDate,
        patientName,
        mobileNo,
        altMobileNo,
        email,
        cityID,
        stateID,
        refName,
        refNo,
        status,
        city,
        dateOfBirth,
        centreName,
        createdBy,
        leadController.leadChildSavedList,
        "Edit",
      );
    } else {
      // ------------------- ADD -------------------
      leadController.addLeadCall(
        "0", // LeadID for new record
        leadNo,
        leadDate,
        patientName,
        mobileNo,
        altMobileNo,
        email,
        cityID,
        stateID,
        refName,
        refNo,
        status,
        city,
        dateOfBirth,
        centreName,
        createdBy,
        leadController.leadChildSavedList,
        "Add",
      );
    }
  }
}
