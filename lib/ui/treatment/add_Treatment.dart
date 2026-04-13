import 'dart:convert';
import 'dart:io';

import 'package:amrutalay/controller/disease_Controller.dart';
import 'package:amrutalay/ui/treatment/treatmentList_Screen.dart';
import 'package:badges/badges.dart' as badges;
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../common/utils.dart';
import '../../controller/treatment_Controller.dart';

class add_Treatment_Screen extends StatefulWidget {
  String? from;
  String? treatID;
  String? patientName;
  String? email;
  String? mobileNo;
  String? cityID;
  String? gender;
  String? age;
  String? visitDate;
  String? createdBy;
  String? city;
  String? dateofBirth;
  String? uniquePatientId;
  String? patientID;

  add_Treatment_Screen({
    super.key,
    this.from,
    this.treatID,
    this.patientName,
    this.email,
    this.mobileNo,
    this.cityID,
    this.gender,
    this.age,
    this.visitDate,
    this.createdBy,
    this.city,
    this.dateofBirth,
    this.uniquePatientId,
    this.patientID,
  });

  @override
  State<add_Treatment_Screen> createState() => _add_Treatment_ScreenState();
}

class _add_Treatment_ScreenState extends State<add_Treatment_Screen> {
  TreatmentController treatmentController = Get.put(TreatmentController());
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
        treatmentController.viewPatientTreatmentCall(widget.treatID ?? "");
        diseaseController.getAllDiseaseCall("");
        treatmentController.loadInitialMobileList(autoSelect: true);
      } else {
        diseaseController.getAllDiseaseCall("");
        treatmentController.getPatientDropDownCall();
        treatmentController.getAllTreatmentCall();
        treatmentController.getAllTermsCall();
        treatmentController.clearTreatment();
        treatmentController.getMobileNoCall("");
        treatmentController.getCityDropDownCall();
        treatmentController.loadInitialMobileList(autoSelect: false);
        treatmentController.ageController.clear();
        treatmentController.visitDateController.text = DateFormat(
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
              Get.to(treatmentListScreen());
            },
            icon: Icon(Icons.arrow_back_ios),
          ),
          title: Text(
            widget.from == "Add"
                ? 'Add Patient Treatment '
                : 'Edit Patient Treatment ',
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
                      if (treatmentController.isLoading2.value ||
                          treatmentController.isLoading9.value ||
                          treatmentController.isLoading0.value ||
                          treatmentController.isLoading10.value ||
                          treatmentController.isLoading8.value ||
                          treatmentController.isLoading3.value) {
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
                                      saveTreatment("Add");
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
                      if (treatmentController.isLoading2.value ||
                          treatmentController.isLoading3.value) {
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
                                      saveTreatment("Edit");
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
                  treatmentController.isLoading2.value ||
                      treatmentController.isLoading9.value ||
                      treatmentController.isLoading0.value ||
                      treatmentController.isLoading10.value ||
                      treatmentController.isLoading8.value ||
                      treatmentController.isLoading3.value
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
            children: [_utils.buildLabel("UniquePatientId")],
          ),
        SizedBox(height: Get.width / 25),
        if (widget.from == "Edit")
          _utils.buildTextField(
            readOnly: true,
            controller: treatmentController.uniquePatientIdController,
            hintText: "UniquePatientId",
          ),
        if (widget.from == "Edit") SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Visit Date")],
        ),
        SizedBox(height: Get.width / 25),
        /* _utils.buildTextField(
          readOnly: true,
          onTap: () async {
            DateTime? pickedDate = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime.now(), // Block previous dates
              lastDate: DateTime(2101),
            );
            if (pickedDate != null) {
           treatmentController.visitDateController.text =
                  DateFormat('dd-MM-yyyy').format(pickedDate);
           treatmentController.calculateNextRememberDate();
            }
          },
          controller: treatmentController.visitDateController,
          hintText: "Date",
        ),*/
        _utils.buildTextField(
          readOnly: true,
          onTap: () async {
            FocusScope.of(context).unfocus();

            DateTime? pickedDate = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime(2101),
            );

            if (pickedDate != null) {
              treatmentController.visitDateController.text = DateFormat(
                'dd-MM-yyyy',
              ).format(pickedDate);

              treatmentController.calculateNextRememberDate();
              treatmentController.calculateAge(); // ✔ NEW
            }
          },
          controller: treatmentController.visitDateController,
          hintText: "Date",
        ),

        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Patient Name")],
        ),
        SizedBox(height: Get.width / 25),
        Obx(
          () => Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: DropdownSearch<String>(
              items: treatmentController.getAllPatientDropdownList
                  .map((e) => e.data!.first.patientName ?? '')
                  .toList(),

              popupProps: PopupProps.menu(
                constraints: BoxConstraints(maxHeight: Get.height / 3.5),
                showSearchBox: true,
              ),

              dropdownDecoratorProps: DropDownDecoratorProps(
                dropdownSearchDecoration: InputDecoration(
                  hintText: "Select Patient",
                  border: InputBorder.none,
                ),
              ),

              onChanged: (value) {
                if (value != null) {
                  treatmentController.onPatientSelected(value);
                }
              },

              selectedItem: treatmentController.selectedPatient.value.isEmpty
                  ? null
                  : treatmentController.selectedPatient.value,
            ),
          ),
        ),

        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Mobile No")],
        ),
        SizedBox(height: Get.width / 25),
        Obx(() {
          return DropdownSearch<String>(
            items: treatmentController.getAllMobileNoList
                .map((e) => e.data!.first.mobileNo!)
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
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(Get.width / 28),
                ),
              ),
              baseStyle: TextStyle(
                color: treatmentController.selectedMobileNo.value.isEmpty
                    ? AppColors.grey
                    : AppColors.black,
              ),
            ),
            onChanged: (value) {
              if (value != null) {
                treatmentController.onMobileSelected(value);
                treatmentController.selectedMobileNo.value = value;
              }
            },
            selectedItem: treatmentController.selectedMobileNo.value.isEmpty
                ? null
                : treatmentController.selectedMobileNo.value,
            itemAsString: (item) => item,
          );
        }),

        SizedBox(height: Get.width / 28),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Email")],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          focusNode: _emailFocus,
          controller: treatmentController.emailController,
          hintText: "Email",
          keyboardType: TextInputType.emailAddress,
        ),
        SizedBox(height: Get.width / 28),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("City")],
        ),
        SizedBox(height: Get.width / 25),
        TypeAheadField<String>(
          suggestionsCallback: (pattern) async {
            return treatmentController.cityList
                .map((e) => e.data!.first.cityName!)
                .where(
                  (city) => city.toLowerCase().contains(pattern.toLowerCase()),
                )
                .toList();
          },
          itemBuilder: (context, city) => ListTile(title: Text(city)),
          onSelected: (city) {
            treatmentController.onCitySelected(city);
          },
          builder: (context, textEditingController, focusNode) {
            return TextFormField(
              controller: treatmentController.cityController,
              focusNode: focusNode,
              decoration: InputDecoration(
                hintText: "Enter City",
                border: OutlineInputBorder(),
              ),
            );
          },
        ),

        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Date of Birth")],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          readOnly: true, // Make read-only when auto-filled
          controller: treatmentController.dateofBirthController,
          hintText: "Date of Birth",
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
                child: Obx(() {
                  return DropdownSearch<String>(
                    items: treatmentController.genderModeList,

                    // Default = null → shows "Select Gender"
                    selectedItem: treatmentController.genderStatus.value.isEmpty
                        ? null
                        : treatmentController.genderStatus.value,

                    popupProps: PopupProps.menu(
                      constraints: BoxConstraints(
                        maxHeight: Get.height / 4,
                        minWidth: Get.width / 8,
                      ),
                      showSearchBox: false,
                    ),

                    dropdownDecoratorProps: DropDownDecoratorProps(
                      dropdownSearchDecoration: InputDecoration(
                        hintText: "Select Gender", // <-- SHOW DEFAULT TEXT
                        filled: true,
                        fillColor: AppColors.white,
                        contentPadding: EdgeInsets.all(
                          MediaQuery.sizeOf(context).width / 20,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            MediaQuery.sizeOf(context).width / 28,
                          ),
                        ),
                      ),
                    ),

                    onChanged: (value) {
                      if (value != null) {
                        treatmentController.genderStatus.value = value;
                        treatmentController.genderStatusId =
                            treatmentController.genderModeMap[value]!;

                        print("Selected Gender = ${value}");
                        print(
                          "Selected Gender ID = ${treatmentController.genderStatusId}",
                        );
                      }
                    },
                  );
                }),
              ),
            ),
          ],
        ),

        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Age")],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          focusNode: _emailFocus,
          readOnly: true,
          controller: treatmentController.ageController,
          hintText: "Age",
          onSubmitted: (_) {
            FocusScope.of(context).unfocus();
          },
          textInputAction: TextInputAction.next,
        ),

        SizedBox(height: Get.width / 25),
        Center(
          child: Text(
            "Disease Details..",
            style: TextStyle(
              fontSize: Get.width / 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Container(
          height: Get.width / 77,
          width: Get.width / 2,
          decoration: BoxDecoration(color: Colors.blue),
        ),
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
              treatmentController.diseaseController.text = suggestion;

              /// 🔥 BIND DISEASE ID (IMPORTANT)
              var selected = diseaseController.getAllDiseaseList
                  .expand((b) => b.data!)
                  .firstWhere((d) => d.diseaseName == suggestion);

              treatmentController.selectedDiseaseID.value = selected.diseaseID
                  .toString();

              print(
                "Disease Name: ${treatmentController.diseaseController.text}",
              );
              print(
                "Selected DiseaseID: ${treatmentController.selectedDiseaseID.value}",
              );
            },
            builder: (context, textEditingController, focusNode) {
              textEditingController.text =
                  treatmentController.diseaseController.text;
              textEditingController.selection = TextSelection.fromPosition(
                TextPosition(offset: textEditingController.text.length),
              );

              return TextFormField(
                controller: treatmentController.diseaseController,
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
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Treatment")],
        ),
        SizedBox(height: Get.width / 28),
        Obx(
          () => Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: DropdownSearch<String>(
              items: treatmentController.getAllTreatmentList
                  .map((e) => e.data!.first.treatmentName ?? '')
                  .toList(),

              popupProps: PopupProps.menu(
                constraints: BoxConstraints(
                  maxHeight: Get.height / 3.5,
                  minWidth: Get.width / 8,
                ),
                showSearchBox: true,
                searchFieldProps: TextFieldProps(
                  decoration: InputDecoration(
                    hintText: "Search Treatment...",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              dropdownDecoratorProps: DropDownDecoratorProps(
                dropdownSearchDecoration: InputDecoration(
                  hintText: "Select Treatment",
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  var selected = treatmentController.getAllTreatmentList
                      .firstWhere(
                        (e) => e.data!.first.treatmentName == newValue,
                      );
                  treatmentController.selectedTreatment.value = newValue;
                  treatmentController.selectedTreatmentID.value = selected
                      .data!
                      .first
                      .treatmentID
                      .toString();
                }
              },
              selectedItem: treatmentController.selectedTreatment.value.isEmpty
                  ? null
                  : treatmentController.selectedTreatment.value,
            ),
          ),
        ),

        // ========== FIXED TERMS DROPDOWN ==========
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Terms")],
        ),
        SizedBox(height: Get.width / 28),
        Obx(
          () => Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: DropdownSearch<String>(
              items: treatmentController.getAllTermsList
                  .map((e) => e.data!.first.termsName ?? '')
                  .toList(),
              popupProps: PopupProps.menu(
                constraints: BoxConstraints(
                  maxHeight: Get.height / 3.5,
                  minWidth: Get.width / 8,
                ),
                showSearchBox: true,
                searchFieldProps: TextFieldProps(
                  decoration: InputDecoration(
                    hintText: "Search Terms...",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              dropdownDecoratorProps: DropDownDecoratorProps(
                dropdownSearchDecoration: InputDecoration(
                  hintText: "Select Terms",
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  var selected = treatmentController.getAllTermsList.firstWhere(
                    (e) => e.data!.first.termsName == newValue,
                  );
                  treatmentController.selectedTerms.value = newValue;
                  treatmentController.selectedTermsID.value = selected
                      .data!
                      .first
                      .termsID
                      .toString();
                }
              },
              selectedItem: treatmentController.selectedTerms.value.isEmpty
                  ? null
                  : treatmentController.selectedTerms.value,
            ),
          ),
        ),

        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Duration")],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          controller: treatmentController.durationController,
          hintText: "Duration",
          onChanged: (_) {
            treatmentController.calculateNextRememberDate();
          },
          textInputAction: TextInputAction.next,
        ),

        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Next Remember Date")],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          readOnly: true,
          onTap: () async {
            //   FocusScope.of(context).requestFocus(_centreNameFocus);
            DateTime? pickedDate = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime.now(), // Block previous dates
              lastDate: DateTime(2101),
            );
            if (pickedDate != null) {
              treatmentController.nextRememberDateController.text = DateFormat(
                'dd-MM-yyyy',
              ).format(pickedDate);
            }
          },
          controller: treatmentController.nextRememberDateController,
          hintText: "Next Remember Date",
        ),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Remarks")],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          //  focusNode: _emailFocus,
          controller: treatmentController.remarksController,
          hintText: "Remarks",
        ),
        SizedBox(height: Get.width * 0.03),
        // Container(
        //   height: Get.width / 4,
        //   width: Get.width / 5,
        //   decoration: BoxDecoration(
        //     borderRadius: BorderRadius.circular(Get.width / 50),
        //     border: Border.all(color: AppColors.grey),
        //   ),
        //   child:
        //       treatmentController.selectedFile != null ||
        //           treatmentController.image.isNotEmpty
        //       ? badges.Badge(
        //           badgeStyle: badges.BadgeStyle(
        //             badgeColor: Colors.white,
        //             padding: EdgeInsets.all(Get.width / 100),
        //             borderRadius: BorderRadius.circular(4),
        //           ),
        //           // badgeContent: GestureDetector(
        //           //     onTap: () {
        //           //       DeleteItemDialog();
        //           //     },
        //           //     child: Icon(Icons.cancel)),
        //           child: Container(
        //             height: Get.width / 4,
        //             width: Get.width / 4,
        //             child: treatmentController.selectedFile != null
        //                 ? Image.file(
        //                     treatmentController.selectedFile!,
        //                     fit: BoxFit.cover,
        //                     width: Get.width,
        //                     height: Get.width,
        //                   )
        //                 : treatmentController.image.isNotEmpty
        //                 ? Image.network(
        //                     treatmentController.image.value,
        //                     fit: BoxFit.cover,
        //                     width: Get.width,
        //                     height: Get.width,
        //                   )
        //                 : Image.asset(
        //                     'assets/images/placeholder.jpeg',
        //                     fit: BoxFit.cover,
        //                     width: Get.width,
        //                     height: Get.width,
        //                   ),
        //           ),
        //         )
        //       : badges.Badge(
        //           badgeStyle: badges.BadgeStyle(
        //             badgeColor: Colors.white,
        //             padding: EdgeInsets.all(Get.width / 100),
        //             borderRadius: BorderRadius.circular(4),
        //           ),
        //           badgeContent: GestureDetector(
        //             onTap: () {
        //               showBottomSheet();
        //             },
        //             child: Icon(Icons.camera_alt),
        //           ),
        //           child: Container(
        //             height: Get.width / 4,
        //             width: Get.width / 4,
        //             child: treatmentController.selectedFile != null
        //                 ? Image.file(
        //                     treatmentController.selectedFile!,
        //                     fit: BoxFit.cover,
        //                     width: Get.width,
        //                     height: Get.width,
        //                   )
        //                 : treatmentController.image.isNotEmpty
        //                 ? Image.network(
        //                     treatmentController.image.value,
        //                     fit: BoxFit.cover,
        //                     width: Get.width,
        //                     height: Get.width,
        //                   )
        //                 : Image.asset(
        //                     'assets/images/placeholder.jpeg',
        //                     fit: BoxFit.cover,
        //                     width: Get.width,
        //                     height: Get.width,
        //                   ),
        //           ),
        //         ),
        // ),
        // ---------------- ADD / UPDATE BUTTON ----------------
        Container(
          height: Get.width / 4,
          width: Get.width / 5,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Get.width / 50),
            border: Border.all(color: AppColors.grey),
          ),
          child:
              (treatmentController.selectedFile != null ||
                  treatmentController.image.isNotEmpty)
              ? badges.Badge(
                  badgeStyle: badges.BadgeStyle(
                    badgeColor: Colors.white,
                    padding: EdgeInsets.all(Get.width / 100),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Container(
                    height: Get.width / 4,
                    width: Get.width / 4,
                    child: _buildImageWidget(
                      (treatmentController.selectedFile ??
                              treatmentController.image.value)
                    ),
                  ),
                )
              : badges.Badge(
                  badgeStyle: badges.BadgeStyle(
                    badgeColor: Colors.white,
                    padding: EdgeInsets.all(Get.width / 100),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  badgeContent: GestureDetector(
                    onTap: () {
                      showBottomSheet();
                    },
                    child: Icon(Icons.camera_alt),
                  ),
                  child: Container(
                    height: Get.width / 4,
                    width: Get.width / 4,
                    child: _buildImageWidget(
                      treatmentController.selectedFile ??
                          treatmentController.image.value,
                    ),
                  ),
                ),
        ),

        SizedBox(height: Get.width * 0.03),
        Obx(
          () => ElevatedButton(
            onPressed: () {
              //   var child = treatmentController.treatmentChildList[index];
              if (treatmentController.isEditMode.value) {
                // UPDATE CHILD
                //  treatmentController.editTreatmentChildSetup(child);
                treatmentController.editTreatmentChild(
                  coSrno: treatmentController.editSrNo.value,
                  treatmentID: treatmentController.selectedTreatmentID.value,
                  treatmentName: treatmentController.selectedTreatment.value,
                  termsID: treatmentController.selectedTermsID.value,
                  termsName: treatmentController.selectedTerms.value,
                  remarks: treatmentController.remarksController.text,
                  diseaseName: treatmentController.diseaseController.text,
                  duration: treatmentController.durationController.text,
                  reminderDate:
                      treatmentController.nextRememberDateController.text,
                  fileUpload: treatmentController.selectedFile,
                );
              } else {
                // ADD CHILD
                treatmentController.addTreatmentChild(
                  treatmentID: treatmentController.selectedTreatmentID.value,
                  treatmentName: treatmentController.selectedTreatment.value,
                  termsID: treatmentController.selectedTermsID.value,
                  termsName: treatmentController.selectedTerms.value,
                  remarks: treatmentController.remarksController.text,
                  diseaseName: treatmentController.diseaseController.text,
                  duration: treatmentController.durationController.text,
                  reminderDate:
                      treatmentController.nextRememberDateController.text,
                  fileUpload: treatmentController.selectedFile,
                );
              }

              /// RESET FIELDS AFTER ADD / UPDATE
              treatmentController.isEditMode(false);
              treatmentController.editSrNo.value = "";
              treatmentController.diseaseController.clear();
              treatmentController.durationController.clear();
              treatmentController.nextRememberDateController.clear();
              treatmentController.selectedFile = null;
              treatmentController.remarksController.clear();
              treatmentController.selectedTerms.value = "";
              treatmentController.selectedTermsID.value = "";
              treatmentController.selectedTreatment.value = "";
              treatmentController.selectedTreatmentID.value = "";
            },
            child: Text(
              treatmentController.isEditMode.value
                  ? "Update Treatment"
                  : "Add Treatment",
            ),
          ),
        ),

        SizedBox(height: Get.width * 0.03),

        // Obx(
        //   () => Container(
        //     width: Get.width,
        //     padding: EdgeInsets.all(12),
        //     decoration: BoxDecoration(
        //       color: Colors.grey.shade100,
        //       borderRadius: BorderRadius.circular(12),
        //     ),
        //     child: treatmentController.treatmentChildList.isEmpty
        //         ? Center(
        //             child: Text(
        //               "No Treatment Added",
        //               style: TextStyle(
        //                 fontSize: Get.width * 0.05,
        //                 fontWeight: FontWeight.w600,
        //               ),
        //             ),
        //           )
        //         : SingleChildScrollView(
        //             scrollDirection: Axis.vertical,
        //             child: Column(
        //               children: treatmentController.treatmentChildList.map((
        //                 item,
        //               ) {
        //                 return Container(
        //                   margin: EdgeInsets.only(bottom: Get.width * 0.01),
        //                   padding: EdgeInsets.all(12),
        //                   decoration: BoxDecoration(
        //                     color: Colors.white,
        //                     borderRadius: BorderRadius.circular(
        //                       Get.width * 0.05,
        //                     ),
        //                     boxShadow: [
        //                       BoxShadow(
        //                         color: Colors.black12,
        //                         blurRadius: 4,
        //                         offset: Offset(0, 2),
        //                       ),
        //                     ],
        //                   ),
        //
        //                   child: Column(
        //                     crossAxisAlignment: CrossAxisAlignment.start,
        //                     children: [
        //                       Row(
        //                         mainAxisAlignment:
        //                             MainAxisAlignment.spaceBetween,
        //                         children: [
        //                           Row(
        //                             children: [
        //                               Text(
        //                                 "Sr No :",
        //                                 style: TextStyle(
        //                                   fontSize: Get.width / 26,
        //                                   color: Colors.grey,
        //                                   fontWeight: FontWeight.bold,
        //                                 ),
        //                               ),
        //                               Text(
        //                                 "${item.CoSrno}",
        //                                 style: TextStyle(
        //                                   fontSize: Get.width / 26,
        //                                   fontWeight: FontWeight.bold,
        //                                 ),
        //                               ),
        //                             ],
        //                           ),
        //                           // SizedBox(height: Get.width*0.01),
        //                           Row(
        //                             children: [
        //                               Text(
        //                                 "Disease:",
        //                                 style: TextStyle(
        //                                   fontSize: Get.width / 26,
        //                                   color: Colors.grey,
        //                                   fontWeight: FontWeight.bold,
        //                                 ),
        //                               ),
        //                               Text(
        //                                 "${item.DiseaseName}",
        //                                 style: TextStyle(
        //                                   fontSize: Get.width / 26,
        //                                   fontWeight: FontWeight.bold,
        //                                 ),
        //                               ),
        //                             ],
        //                           ),
        //                         ],
        //                       ),
        //                       Divider(),
        //                       SizedBox(height: Get.width * 0.01),
        //                       Row(
        //                         children: [
        //                           Text(
        //                             "Treatment : ",
        //                             style: TextStyle(
        //                               fontSize: Get.width / 26,
        //                               color: Colors.grey,
        //                               fontWeight: FontWeight.bold,
        //                             ),
        //                           ),
        //                           Text(
        //                             "${item.TreatmentName}",
        //                             style: TextStyle(
        //                               fontSize: Get.width / 26,
        //                               fontWeight: FontWeight.bold,
        //                             ),
        //                           ),
        //                         ],
        //                       ),
        //                       SizedBox(height: Get.width * 0.01),
        //                       Row(
        //                         mainAxisAlignment:
        //                             MainAxisAlignment.spaceBetween,
        //                         children: [
        //                           Row(
        //                             children: [
        //                               Text(
        //                                 "Terms : ",
        //                                 style: TextStyle(
        //                                   fontSize: Get.width / 26,
        //                                   color: Colors.grey,
        //                                   fontWeight: FontWeight.bold,
        //                                 ),
        //                               ),
        //                               Text(
        //                                 "${item.TermsName}",
        //                                 style: TextStyle(
        //                                   fontSize: Get.width / 26,
        //                                   fontWeight: FontWeight.bold,
        //                                 ),
        //                               ),
        //                             ],
        //                           ),
        //
        //                           Row(
        //                             children: [
        //                               Text(
        //                                 "Duration : ",
        //                                 style: TextStyle(
        //                                   fontSize: Get.width / 26,
        //                                   color: Colors.grey,
        //                                   fontWeight: FontWeight.bold,
        //                                 ),
        //                               ),
        //                               Text(
        //                                 "${item.Duration}",
        //                                 style: TextStyle(
        //                                   fontSize: Get.width / 26,
        //                                   fontWeight: FontWeight.bold,
        //                                 ),
        //                               ),
        //                             ],
        //                           ),
        //                         ],
        //                       ),
        //
        //                       SizedBox(height: Get.width * 0.01),
        //                       Text(
        //                         "Remarks: ${item.Remarks ?? ""}",
        //                         style: TextStyle(
        //                           fontSize: Get.width / 26,
        //                           fontWeight: FontWeight.bold,
        //                         ),
        //                       ),
        //
        //                       SizedBox(height: Get.width * 0.01),
        //                       Row(
        //                         mainAxisAlignment: MainAxisAlignment.end,
        //                         children: [
        //                           Container(
        //                             height: Get.width * 0.2,
        //                             width: Get.width * 0.2,
        //                             decoration: BoxDecoration(
        //                               borderRadius: BorderRadius.circular(10),
        //                               border: Border.all(color: Colors.grey),
        //                             ),
        //                             child: _buildImageWidget(item.FileUpload),
        //                           ),
        //                           IconButton(
        //                             icon: Icon(Icons.edit, color: Colors.green),
        //                             onPressed: () {
        //                               // var child = item;   // OR treatmentController.treatmentChildList[index]
        //                               // treatmentController.editTreatmentChildSetup(child);
        //                               treatmentController.isEditMode(true);
        //
        //                               treatmentController.editSrNo.value = item.CoSrno ?? "";
        //                               treatmentController.diseaseController.text = item.DiseaseName ?? "";
        //                               treatmentController.selectedTreatment.value = item.TreatmentName ?? "";
        //                               treatmentController.selectedTreatmentID.value = item.TreatmentID ?? "";
        //                               treatmentController.selectedTerms.value = item.TermsName ?? "";
        //                               treatmentController.selectedTermsID.value = item.TermsID ?? "";
        //                               treatmentController.durationController.text = item.Duration ?? "";
        //                               treatmentController.nextRememberDateController.text = item.ReminderDate ?? "";
        //                               treatmentController.remarksController.text = item.Remarks ?? "";
        //                            //   treatmentController.selectedFile = item.FileUpload;
        //                               if (item.FileUpload is String && item.FileUpload.toString().isNotEmpty) {
        //                                 // URL image
        //                                 treatmentController.selectedFile = null;
        //                                 treatmentController.image.value = item.FileUpload;
        //                               } else if (item.FileUpload is File) {
        //                                 // Local file
        //                                 treatmentController.selectedFile = item.FileUpload;
        //                                 treatmentController.image.value = "";
        //                               } else {
        //                                 // No image
        //                                 treatmentController.selectedFile = null;
        //                                 treatmentController.image.value = "";
        //                               }
        //                             },
        //                           ),
        //                           IconButton(
        //                             icon: Icon(Icons.delete, color: Colors.red),
        //                             onPressed: () {
        //                               treatmentController.deleteTreatmentChild(
        //                                 item.CoSrno ?? "",
        //                               );
        //                             },
        //                           ),
        //                         ],
        //                       ),
        //                     ],
        //                   ),
        //                 );
        //               }).toList(),
        //             ),
        //           ),
        //   ),
        // ),
        Obx(
              () => Card(
                elevation: 2,
                child: Container(
                            width: Get.width,
                            height: Get.height * 0.5, // ← This prevents overflow (adjust as needed)
                            padding: EdgeInsets.all( Get.width/55),
                            decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                            ),
                            child: treatmentController.treatmentChildList.isEmpty
                  ? Center(
                child: Text(
                  "No Treatment Added",
                  style: TextStyle(
                    fontSize: Get.width * 0.05,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                            )
                  : Scrollbar(
                thumbVisibility: true, // ← Always shows the scrollbar (looks professional)
                thickness: 8,
                radius: Radius.circular(20),
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(), // Nice feel on mobile
                  child: Column(
                    children: treatmentController.treatmentChildList.map((item) {
                      return Card(
                        elevation: 2,
                        child: Container(
                          margin: EdgeInsets.only(bottom: Get.width * 0.01),
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(Get.width * 0.05),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // === YOUR ORIGINAL UI BELOW (100% UNCHANGED) ===

                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        "Sr No :",
                                        style: TextStyle(
                                          fontSize: Get.width / 26,
                                          color: Colors.grey,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        "${item.CoSrno}",
                                        style: TextStyle(
                                          fontSize: Get.width / 26,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        "Disease:",
                                        style: TextStyle(
                                          fontSize: Get.width / 26,
                                          color: Colors.grey,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        "${item.DiseaseName}",
                                        style: TextStyle(
                                          fontSize: Get.width / 26,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Divider(),
                              SizedBox(height: Get.width * 0.01),
                              Row(
                                children: [
                                  Text(
                                    "Treatment : ",
                                    style: TextStyle(
                                      fontSize: Get.width / 26,
                                      color: Colors.grey,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "${item.TreatmentName}",
                                    style: TextStyle(
                                      fontSize: Get.width / 26,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: Get.width * 0.01),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        "Terms : ",
                                        style: TextStyle(
                                          fontSize: Get.width / 26,
                                          color: Colors.grey,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        "${item.TermsName}",
                                        style: TextStyle(
                                          fontSize: Get.width / 26,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        "Duration : ",
                                        style: TextStyle(
                                          fontSize: Get.width / 26,
                                          color: Colors.grey,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        "${item.Duration}",
                                        style: TextStyle(
                                          fontSize: Get.width / 26,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: Get.width * 0.01),
                              Text(
                                "Remarks: ${item.Remarks ?? ""}",
                                style: TextStyle(
                                  fontSize: Get.width / 26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: Get.width * 0.01),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    height: Get.width * 0.2,
                                    width: Get.width * 0.2,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(color: Colors.grey),
                                    ),
                                    child: _buildImageWidget(item.FileUpload),
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.edit, color: Colors.green),
                                    onPressed: () {
                                      treatmentController.isEditMode(true);

                                      treatmentController.editSrNo.value = item.CoSrno ?? "";
                                      treatmentController.diseaseController.text = item.DiseaseName ?? "";
                                      treatmentController.selectedTreatment.value = item.TreatmentName ?? "";
                                      treatmentController.selectedTreatmentID.value = item.TreatmentID ?? "";
                                      treatmentController.selectedTerms.value = item.TermsName ?? "";
                                      treatmentController.selectedTermsID.value = item.TermsID ?? "";
                                      treatmentController.durationController.text = item.Duration ?? "";
                                      treatmentController.nextRememberDateController.text = item.ReminderDate ?? "";
                                      treatmentController.remarksController.text = item.Remarks ?? "";

                                      if (item.FileUpload is String && item.FileUpload.toString().isNotEmpty) {
                                        treatmentController.selectedFile = null;
                                        treatmentController.image.value = item.FileUpload;
                                      } else if (item.FileUpload is File) {
                                        treatmentController.selectedFile = item.FileUpload;
                                        treatmentController.image.value = "";
                                      } else {
                                        treatmentController.selectedFile = null;
                                        treatmentController.image.value = "";
                                      }
                                    },
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.delete, color: Colors.red),
                                    onPressed: () {
                                      treatmentController.deleteTreatmentChild(item.CoSrno ?? "");
                                    },
                                  ),
                                ],
                              ),

                              // === END OF YOUR ORIGINAL UI ===
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                            ),
                          ),
              ),
        ),
      ],
    );
  }

  void saveTreatment(String from) async {


    if (treatmentController.selectedMobileNo.value.isEmpty) {
      Get.snackbar(
        "Alert",
        "Please select Mobile Number",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }



    if (treatmentController.treatmentChildList.isEmpty) {
      Get.snackbar(
        "Alert",
        "Please add at least one treatment detail",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // Get patient ID from dropdown or API
    String patientID = "";
    if (treatmentController.getAllPatientDropdownList.isNotEmpty) {
      var selectedPatient = treatmentController.getAllPatientDropdownList
          .firstWhere(
            (e) =>
                e.data!.first.patientName ==
                treatmentController.selectedPatient.value,
          );
      patientID = selectedPatient?.data?.first.patientName?.toString() ?? "0";
    }

    // Prepare treatment child data
    List<Map<String, dynamic>> treatmentChilds = [];



    if (from == "Add") {
      // Add new treatment
      treatmentController.addTreatmentCall(
        "0", // treatID (0 for new)
        treatmentController.selectedPatient.value,
        treatmentController.emailController.text,
        treatmentController.selectedMobileNo.value,
        treatmentController.selectedCityID, // Ensure this is set
        treatmentController.genderStatusId,
        treatmentController.ageController.text,
        treatmentController.visitDateController.text,
        GetStorage().read("name") ?? "", // Make sure createdBy is set
        treatmentController.cityController.text,
        treatmentController.dateofBirthController.text,
        "0", //treatmentController.uniquePatientIdController.text,
        "0", // patientID,
        treatmentController.treatmentChildSavedList,
        "Add",
      );
    } else {
      // Edit existing treatment
      treatmentController.editTreatmentCall(
        widget.treatID ?? "0",
        treatmentController.selectedPatient.value,
        treatmentController.emailController.text,
        treatmentController.selectedMobileNo.value,
        treatmentController.selectedCityID,
        treatmentController.genderStatusId,
        treatmentController.ageController.text,
        treatmentController.visitDateController.text,
        GetStorage().read("name") ?? "",
        treatmentController.cityController.text,
        treatmentController.dateofBirthController.text,
        "0", // treatmentController.uniquePatientIdController.text,
        "0", //  patientID,
        treatmentController.treatmentChildSavedList,
        "Edit",
      );
    }
  }

  Future<String?> _convertFileToBase64(File? file) async {
    if (file == null) return null;
    try {
      List<int> bytes = await file.readAsBytes();
      return base64Encode(bytes);
    } catch (e) {
      print("Error converting file to base64: $e");
      return null;
    }
  }

  Widget _buildImageWidget(dynamic fileUpload) {
    if (fileUpload is File) {
      return Image.file(fileUpload, fit: BoxFit.cover);
    } else if (fileUpload is String && fileUpload.isNotEmpty) {
      return Image.network(fileUpload, fit: BoxFit.cover);
    } else {
      return Image.asset(
        'assets/images/placeholder.jpeg',
        fit: BoxFit.cover,
      );
    }
  }


  pickImage() async {
    XFile? pickedFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
      maxWidth: 300,
      maxHeight: 300,
    );
    if (pickedFile != null) {
      treatmentController.selectedFile = File(pickedFile.path);
      setState(() {});
    }
  }

  Future pickImageFromGallery() async {
    try {
      final image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (image == null) return;
      final imageTemp = File(image.path);
      setState(() => treatmentController.selectedFile = imageTemp);
    } on PlatformException catch (e) {
      print('Failed to pick image: $e');
    }
  }

  void showBottomSheet() {
    Get.bottomSheet(
      Container(
        height: Get.width / 4,
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            GestureDetector(
              onTap: () {
                pickImage();
                Get.back();
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.camera_alt,
                    color: AppColors.appColor,
                    size: Get.width / AppFontsSize.ImageSize,
                  ),
                  Text(
                    'Camera',
                    style: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.w400,
                      fontSize: Get.width / AppFontsSize.appRegularTextSize,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                pickImageFromGallery();
                Get.back();
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.photo_library,
                    color: AppColors.appColor,
                    size: Get.width / AppFontsSize.ImageSize,
                  ),
                  Text(
                    'Gallery',
                    style: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.w400,
                      fontSize: Get.width / AppFontsSize.appRegularTextSize,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
