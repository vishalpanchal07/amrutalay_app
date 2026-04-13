// import 'package:amrutalay/common/utils.dart';
// import 'package:amrutalay/controller/treatment_FollowUp_Controller.dart';
// import 'package:amrutalay/ui/followupTreatment/treatment_FollowUpList.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:dropdown_search/dropdown_search.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:intl/intl.dart';
//
// import '../../common/app_colors.dart';
// import '../../common/app_font_size.dart';
// import '../../common/display_loader.dart';
// import '../../controller/timer_controller.dart';
// import '../../model/treatment_FollowUpChild_Model.dart';
//
// class AddTreatmentFollowUp extends StatefulWidget {
//   String? treatmentFollowupID;
//   String? treatID;
//   String? treatmentChildID;
//   String? patientName;
//   String? personName;
//   String? crBy;
//   String? status;
//   String? followUpNo;
//   String? from;
//
//   AddTreatmentFollowUp({
//     this.treatmentFollowupID,
//     this.treatID,
//     this.treatmentChildID,
//     this.patientName,
//     this.personName,
//     this.crBy,
//     this.status,
//     this.followUpNo,
//     this.from,
//     Key? key,
//   }) : super(key: key);
//
//   @override
//   State<AddTreatmentFollowUp> createState() => _AddTreatmentFollowUpState();
// }
//
// class _AddTreatmentFollowUpState extends State<AddTreatmentFollowUp> {
// TreatmentFollowUpController _addFollowUpController =
// Get.put(TreatmentFollowUpController());
//   final TimerController timerController = Get.find<TimerController>();
//
//   DateTime? selectedDate;
//   DateTime? selectedDate1;
// Utils _utils = Utils();
// String? _editingCoSrno;
//   final FocusNode _emailFocus = FocusNode();
// void _resetChildForm() {
//   _addFollowUpController.diseaseNameController.clear();
//   _addFollowUpController.treatmentNameController.clear();
//   _addFollowUpController.termsNameController.clear();
//   _addFollowUpController.medicineDetailsController.clear();
//   _addFollowUpController.followupDetailsController.clear();
//   selectedDate = null;
//   selectedDate1 = null;
//   _addFollowUpController.followupDateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
//   _addFollowUpController.nextFollowupController.text = "";
//   _editingCoSrno = null;
// }
//
// void _startEditChild(TreatmentFollowupChildModel child) {
//   _editingCoSrno = child.coSrno;
//   _addFollowUpController.diseaseNameController.text = child.diseaseName.toString();
//   _addFollowUpController.treatmentNameController.text = child.treatmentType.toString();
//   _addFollowUpController.termsNameController.text = child.termsName.toString();
//   _addFollowUpController.medicineDetailsController.text =child.medicineDetails.toString();
//   _addFollowUpController.followupDetailsController.text = child.followupDetails.toString();
//   // Parse dates
//   try {
//     selectedDate1 = DateFormat('dd/MM/yyyy').parse(child.followupDate.toString());
//     _addFollowUpController.followupDateController.text = child.followupDate.toString();
//   } catch (_) {}
//   try {
//     selectedDate = DateFormat('dd/MM/yyyy').parse(child.nextFollowupVisitDate.toString());
//     _addFollowUpController.nextFollowupController.text = child.nextFollowupVisitDate.toString();
//   } catch (_) {}
// }
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (widget.from == "Add") {
//
//         _addFollowUpController.nextFollowupController.text = DateFormat(
//           'dd/MM/yyyy',
//         ).format(DateTime.now());
//         _addFollowUpController.followupDateController.text = DateFormat(
//           'dd/MM/yyyy',
//         ).format(DateTime.now());
//         print("visitID + ${widget.treatID.toString()}");
//         _addFollowUpController.followupDetailsController.clear();
//         _addFollowUpController.personNameController.clear();
//         _addFollowUpController.selectedValue = "RUNNING";
//         // _addFollowUpController.patientNameController.text = widget.patientName ?? "";
//         _addFollowUpController.personNameController.text =
//             GetStorage().read('name') ?? "";
//
//       } else {
//         _addFollowUpController.getTreatmentFollowUpChildListData(widget.treatID.toString());
//         _addFollowUpController.viewTreatmentFollowupCall(widget.treatmentFollowupID.toString());
//
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.grey1,
//       appBar: AppBar(
//         backgroundColor: AppColors.appColor,
//         centerTitle: true,
//         leading: IconButton(onPressed: () {
//           Get.to(TreatmentFollowuplist());
//         }, icon: Icon(Icons.arrow_back)),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
//         ),
//         title: Text(
//           widget.from == "Add" ? 'Create Treatment Follow Up' : 'Edit Treatment Follow Up',
//           style: TextStyle(
//             color: AppColors.white,
//             fontFamily: "roboto",
//             fontSize: Get.width / AppFontsSize.appHeaderTextSize,
//           ),
//         ),
//         iconTheme: IconThemeData(color: Colors.white),
//       ),
//       body: Stack(
//         children: [
//           SingleChildScrollView(
//             child: Container(
//               margin: EdgeInsets.only(
//                 left: Get.width / 20,
//                 bottom: Get.width / 10,
//                 top: Get.width / 28,
//                 right: Get.width / 20,
//               ),
//               child: Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [_utils.buildLabel("Person Name")],
//                   ),
//                   SizedBox(height: Get.width / 25),
//                   _utils.buildTextField(
//                     controller: _addFollowUpController.personNameController,
//                     hintText: "Person Name",
//                   ),
//                   SizedBox(height: Get.width / 25),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [_utils.buildLabel("Disease Name")],
//                   ),
//                   SizedBox(height: Get.width / 25),
//                   _utils.buildTextField(
//                       controller: _addFollowUpController.diseaseNameController,
//                       hintText: "Disease Name",
//                   ),
//                   SizedBox(height: Get.width / 28),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [_utils.buildLabel("Treatment Name")],
//                   ),
//                   SizedBox(height: Get.width / 25),
//                   _utils.buildTextField(
//                       controller: _addFollowUpController.treatmentNameController,
//                       hintText: "Treatment Name",
//                   ),
//                   SizedBox(height: Get.width / 28),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [_utils.buildLabel("Terms Name")],
//                   ),
//                   SizedBox(height: Get.width / 25),
//                   _utils.buildTextField(
//                       controller: _addFollowUpController.termsNameController,
//                       hintText: "Terms Name",
//                   ),
//                   SizedBox(height: Get.width / 28),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [_utils.buildLabel("Medicine Details")],
//                   ),
//                   SizedBox(height: Get.width / 25),
//                   _utils.buildTextField(
//                       controller: _addFollowUpController.medicineDetailsController,
//                       hintText: "Medicine Details",
//                   ),
//
//                   SizedBox(height: Get.width / 28),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [_utils.buildLabel("Followup Details")],
//                   ),
//                   SizedBox(height: Get.width / 25),
//                   _utils.buildTextField(
//                     controller: _addFollowUpController.followupDetailsController,
//                     hintText: "Followup Details",
//                   ),
//                   SizedBox(height: Get.width / 28),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [_utils.buildLabel("Followup Date")],
//                   ),
//                   SizedBox(height: Get.width / 25),
//                   _utils.buildTextField(
//                     controller: _addFollowUpController.followupDateController,
//                     hintText: "Followup Date",
//                     onTap: () {
//                       _followUpDate(context);
//                     },
//                   ),
//                   SizedBox(height: Get.width / 25),
//
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [_utils.buildLabel("Next Followup Date")],
//                   ),
//                   SizedBox(height: Get.width / 25),
//                   _utils.buildTextField(
//                     controller: _addFollowUpController.nextFollowupController,
//                     hintText: "NextFollowup Date",
//                     onTap: () {
//                       _nextFollowUpDate(context);
//                     },
//                   ),
//                   SizedBox(height: Get.width / 28),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       Text(
//                         "Follow Date",
//                         style: TextStyle(
//                           color: AppColors.black,
//                           fontWeight: FontWeight.bold,
//                           fontSize: Get.width / AppFontsSize.appRegularTextSize,
//                           fontFamily: "roboto",
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: Get.width / 25),
//                   Row(
//                     children: [
//                       TextFormField(
//                         controller:
//                         _addFollowUpController.followupDateController,
//                         decoration: InputDecoration(
//                           filled: true,
//                           fillColor: AppColors.grey1,
//                           hintText: "Follow Date",
//                           hintStyle: TextStyle(
//                             color: AppColors.grey,
//                             fontFamily: "roboto",
//                             fontSize:
//                             Get.width / AppFontsSize.appRegularTextSize,
//                           ),
//                           contentPadding: EdgeInsets.all(Get.width / 24),
//                           suffixIcon: Icon(
//                             Icons.arrow_drop_down,
//                             color: AppColors.appColor,
//                           ),
//                           enabledBorder: OutlineInputBorder(
//                             borderSide: BorderSide(
//                               width: 1,
//                               color: AppColors.border,
//                             ),
//                             borderRadius: BorderRadius.circular(
//                               Get.width / 32,
//                             ),
//                           ),
//                           focusedBorder: OutlineInputBorder(
//                             borderSide: BorderSide(
//                               width: 1,
//                               color: AppColors.appColor,
//                             ),
//                             borderRadius: BorderRadius.circular(
//                               Get.width / 32,
//                             ),
//                           ),
//                         ),
//                         onTap: () {
//                           _followUpDate(context);
//                         },
//                         readOnly: true,
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: Get.width / 25),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       Text(
//                         "Next Follow  Date",
//                         style: TextStyle(
//                           color: AppColors.black,
//                           fontWeight: FontWeight.bold,
//                           fontSize: Get.width / AppFontsSize.appRegularTextSize,
//                           fontFamily: "roboto",
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: Get.width / 25),
//                   Row(
//                     children: [
//                       TextFormField(
//                         controller:
//                         _addFollowUpController.nextFollowupController,
//                         decoration: InputDecoration(
//                           filled: true,
//                           fillColor: AppColors.grey1,
//                           hintText: "NextFollowupDate",
//                           hintStyle: TextStyle(
//                             color: AppColors.grey,
//                             fontFamily: "roboto",
//                             fontSize:
//                             Get.width / AppFontsSize.appRegularTextSize,
//                           ),
//                           contentPadding: EdgeInsets.all(Get.width / 24),
//                           suffixIcon: Icon(
//                             Icons.arrow_drop_down,
//                             color: AppColors.appColor,
//                           ),
//                           enabledBorder: OutlineInputBorder(
//                             borderSide: BorderSide(
//                               width: 1,
//                               color: AppColors.border,
//                             ),
//                             borderRadius: BorderRadius.circular(
//                               Get.width / 32,
//                             ),
//                           ),
//                           focusedBorder: OutlineInputBorder(
//                             borderSide: BorderSide(
//                               width: 1,
//                               color: AppColors.appColor,
//                             ),
//                             borderRadius: BorderRadius.circular(
//                               Get.width / 32,
//                             ),
//                           ),
//                         ),
//                         onTap: () {
//                           _nextFollowUpDate(context);
//                         },
//                         readOnly: true,
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: Get.width / 25),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       Text(
//                         "Status",
//                         style: TextStyle(
//                           color: AppColors.black,
//                           fontWeight: FontWeight.bold,
//                           fontSize: Get.width / AppFontsSize.appRegularTextSize,
//                           fontFamily: "roboto",
//                         ),
//                       ),
//                       Container(
//                         padding: EdgeInsets.all(Get.width / 55),
//                         decoration: BoxDecoration(
//                           border: Border.all(
//                             color: AppColors.border, // Border color
//                             width: 0.8, // Border width
//                           ),
//                           borderRadius: BorderRadius.circular(Get.width / 35),
//                         ),
//                         child: DropdownSearch<String>(
//                           items: _addFollowUpController.dropdownValues,
//                           popupProps: PopupProps.menu(
//                             showSearchBox: true,
//                             fit: FlexFit.loose,
//                           ),
//                           dropdownButtonProps:
//                           DropdownButtonProps(), // Correct property
//                           dropdownDecoratorProps: DropDownDecoratorProps(
//                             // Correct property
//                             baseStyle: TextStyle(
//                               color: AppColors.black,
//                               fontFamily: "roboto",
//                               fontSize: Get.width / AppFontsSize.appRegularTextSize,
//                             ),
//                             dropdownSearchDecoration: InputDecoration(
//                               border: InputBorder.none,
//                             ),
//                           ),
//                           onChanged: (String? newValue) {
//                             setState(() {
//                               _addFollowUpController.selectedValue = newValue!;
//                             });
//                           },
//                           selectedItem: _addFollowUpController.selectedValue,
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: Get.width / 25),
//                   Container(
//                     width: Get.width / 2,
//                     decoration: BoxDecoration(
//                       color: AppColors.appColor,
//                       borderRadius: BorderRadius.circular(Get.width / 30),
//                     ),
//                     child: TextButton(
//                       onPressed: () async {
//                         print("from = ${widget.from.toString()}");
//                         if (widget.from == "Add") {
//                           if (_addFollowUpController.personNameController.text
//                               .trim()
//                               .isEmpty) {
//                             Get.snackbar(
//                               'Alert',
//                               'Please enter PersonName',
//                               colorText: AppColors.white,
//                               backgroundColor: Colors.red,
//                             );
//                           } else if (_addFollowUpController
//                               .followupDetailsController
//                               .text
//                               .trim()
//                               .isEmpty) {
//                             Get.snackbar(
//                               'Alert',
//                               'Please enter FollowUpDetails',
//                               colorText: AppColors.white,
//                               backgroundColor: Colors.red,
//                             );
//                           } else if (_addFollowUpController
//                               .nextFollowupController
//                               .text
//                               .trim()
//                               .isEmpty) {
//                             Get.snackbar(
//                               'Alert',
//                               'Please enter Next Follow Visit Date',
//                               colorText: AppColors.white,
//                               backgroundColor: Colors.red,
//                             );
//                           } else if (_addFollowUpController.selectedValue.toString().isEmpty) {
//                             Get.snackbar(
//                               'Alert',
//                               'Please Select Value',
//                               colorText: AppColors.white,
//                               backgroundColor: Colors.red,
//                             );
//                           } else {
//                             var connectivityResult = await (Connectivity()
//                                 .checkConnectivity());
//                             if (connectivityResult == ConnectivityResult.none) {
//                               Get.snackbar(
//                                 'Alert',
//                                 'Please check your internet connection.',
//                                 colorText: AppColors.white,
//                                 backgroundColor: Colors.red,
//                               );
//                             } else {
//                               // _addFollowUpController.addTreatmentFollowupCall(
//                               //   widget.leadFollowUpID ?? "0",
//                               //   GetStorage().read("LeadID").toString(), // widget.leadID.toString(),
//                               //   GetStorage().read("LeadNo").toString(),//widget.leadNo.toString(),
//                               //   GetStorage().read("PatientName").toString(),// widget.patientName.toString(),
//                               //   GetStorage().read("Disease").toString(),// widget.diseaseName.toString(),
//                               //   _addFollowUpController.followupDetailsController.text.trim().toString(),
//                               //   _addFollowUpController.personNameController.text.trim().toString(),
//                               //   _addFollowUpController.nextFollowupController.text.trim().toString(),
//                               //   GetStorage().read("name").toString(),//widget.crBy.toString(),
//                               //   _addFollowUpController.selectedValue.toString(),
//                               //   "0", // widget.followUpNo.toString(),
//                               //   _addFollowUpController.followupDateController.text.trim().toString(), // widget.followupDate.toString(),
//                               //   widget.from.toString(),
//                               // );
//
//                             }
//                           }
//                         } else if (widget.from == "Edit") {
//                           if (_addFollowUpController.personNameController.text
//                               .trim()
//                               .isEmpty) {
//                             Get.snackbar(
//                               'Alert',
//                               'Please enter PersonName',
//                               colorText: AppColors.white,
//                               backgroundColor: Colors.red,
//                             );
//                           } else if (_addFollowUpController
//                               .followupDetailsController
//                               .text
//                               .trim()
//                               .isEmpty) {
//                             Get.snackbar(
//                               'Alert',
//                               'Please enter FollowUpDetails',
//                               colorText: AppColors.white,
//                               backgroundColor: Colors.red,
//                             );
//                           } else if (_addFollowUpController
//                               .nextFollowupController
//                               .text
//                               .trim()
//                               .isEmpty) {
//                             Get.snackbar(
//                               'Alert',
//                               'Please enter Next Follow Visit Date',
//                               colorText: AppColors.white,
//                               backgroundColor: Colors.red,
//                             );
//                           } else if (_addFollowUpController.selectedValue.toString().isEmpty) {
//                             Get.snackbar(
//                               'Alert',
//                               'Please Select Value',
//                               colorText: AppColors.white,
//                               backgroundColor: Colors.red,
//                             );
//                           } else {
//                             var connectivityResult = await (Connectivity()
//                                 .checkConnectivity());
//                             if (connectivityResult == ConnectivityResult.none) {
//                               Get.snackbar(
//                                 'Alert',
//                                 'Please check your internet connection.',
//                                 colorText: AppColors.white,
//                                 backgroundColor: Colors.red,
//                               );
//                             } else {
//                               // _addFollowUpController.editFollowUpListCall(
//                               //   widget.leadFollowUpID.toString(),
//                               //   GetStorage().read("LeadID").toString(), // widget.leadID.toString(),
//                               //   GetStorage().read("LeadNo").toString(),//widget.leadNo.toString(),
//                               //   GetStorage().read("PatientName").toString(),// widget.patientName.toString(),
//                               //   GetStorage().read("Disease").toString(),// widget.diseaseName.toString(),
//                               //   _addFollowUpController.followupDetailsController.text.trim().toString(),
//                               //   _addFollowUpController.personNameController.text.trim().toString(),
//                               //   _addFollowUpController.nextFollowupController.text.trim().toString(),
//                               //   widget.crBy.toString(),
//                               //   _addFollowUpController.selectedValue.toString(),
//                               //   "0", // widget.followUpNo.toString(),
//                               //   _addFollowUpController.followupDateController.text.trim().toString(), // widget.followupDate.toString(),
//                               //   widget.from.toString(),
//                               // );
//
//                             }
//                           }
//                         }
//                       },
//                       child: Text(
//                         "SAVE",
//                         style: TextStyle(
//                           color: AppColors.white,
//                           fontFamily: "roboto",
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Obx(
//                 () => _addFollowUpController.isLoading.value ||
//                 _addFollowUpController.isLoading2.value ||
//                 _addFollowUpController.isLoading4.value
//                 ? displayLoader()
//                 : Container(),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Future<void> _nextFollowUpDate(BuildContext context) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: selectedDate ?? DateTime.now(),
//       firstDate: DateTime(1900),
//       lastDate: DateTime(2100),
//     );
//
//     if (picked != null && picked != selectedDate) {
//       setState(() {
//         selectedDate = picked;
//         _addFollowUpController.nextFollowupController.text = DateFormat(
//           'dd/MM/yyyy',
//         ).format(selectedDate!);
//       });
//     }
//   }
//
//   Future<void> _followUpDate(BuildContext context) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: selectedDate1 ?? DateTime.now(),
//       firstDate: DateTime(1900),
//       lastDate: DateTime(2100),
//     );
//
//     if (picked != null && picked != selectedDate1) {
//       setState(() {
//         selectedDate1 = picked;
//         _addFollowUpController.followupDateController.text = DateFormat(
//           'dd/MM/yyyy',
//         ).format(selectedDate1!);
//       });
//     }
//   }
// }
import 'package:amrutalay/common/utils.dart';
import 'package:amrutalay/controller/treatment_FollowUp_Controller.dart';
import 'package:amrutalay/ui/followupTreatment/treatment_FollowUpList.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../controller/timer_controller.dart';
import '../../model/treatment_FollowUpChild_Model.dart';

class AddTreatmentFollowUp extends StatefulWidget {
  final String? treatmentFollowupID;
  final String? treatID;
  final String? treatmentChildID;
  final String? patientName;
  final String? personName;
  final String? crBy;
  final String? status;
  final String? followUpNo;
  final String? from;

  const AddTreatmentFollowUp({
    this.treatmentFollowupID,
    this.treatID,
    this.treatmentChildID,
    this.patientName,
    this.personName,
    this.crBy,
    this.status,
    this.followUpNo,
    this.from,
    Key? key,
  }) : super(key: key);

  @override
  State<AddTreatmentFollowUp> createState() => _AddTreatmentFollowUpState();
}

class _AddTreatmentFollowUpState extends State<AddTreatmentFollowUp> {
  final TreatmentFollowUpController _controller = Get.put(
    TreatmentFollowUpController(),
  );
  final TimerController timerController = Get.find<TimerController>();
  final Utils _utils = Utils();

  DateTime? selectedDate;
  DateTime? selectedDate1;
  String? _editingCoSrno;

  void _resetChildForm() {
    _controller.diseaseNameController.clear();
    _controller.treatmentNameController.clear();
    _controller.termsNameController.clear();
    _controller.medicineDetailsController.clear();
    _controller.followupDetailsController.clear();
    _controller.followupDateController.text = DateFormat(
      'dd/MM/yyyy',
    ).format(DateTime.now());
    _controller.nextFollowupController.text = "";
    _editingCoSrno = null;
  }

  void _startEditChild(TreatmentFollowupChildModel child) {
    _editingCoSrno = child.coSrno;
    _controller.diseaseNameController.text = child.diseaseName ?? '';
    _controller.treatmentNameController.text = child.treatmentType ?? '';
    _controller.termsNameController.text = child.termsName ?? '';
    _controller.medicineDetailsController.text = child.medicineDetails ?? '';
    _controller.followupDetailsController.text = child.followupDetails ?? '';

    try {
      selectedDate1 = DateFormat('dd/MM/yyyy').parse(child.followupDate ?? '');
      _controller.followupDateController.text = child.followupDate ?? '';
    } catch (_) {}

    try {
      selectedDate = DateFormat(
        'dd/MM/yyyy',
      ).parse(child.nextFollowupVisitDate ?? '');
      _controller.nextFollowupController.text =
          child.nextFollowupVisitDate ?? '';
    } catch (_) {}
  }

  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     if (widget.from == "Add") {
  //       _controller.personNameController.text = GetStorage().read('name') ?? '';
  //       _controller.selectedValue = "RUNNING";
  //       _controller.followupDateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
  //       _controller.nextFollowupController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
  //       _controller.getTreatmentFollowUpChildListData(widget.treatID!);
  //     } else {
  //       _controller.viewTreatmentFollowupCall(widget.treatmentFollowupID!);
  //       _controller.getTreatmentFollowUpChildListData(widget.treatID!);
  //
  //     }
  //   });
  // }
  // @override
  // void initState() {
  //   super.initState();
  //
  //   WidgetsBinding.instance.addPostFrameCallback((_) async {
  //     final String treatId = widget.treatID ?? GetStorage().read("TreatID") ?? "";
  //
  //     if (treatId.isEmpty) {
  //       Get.snackbar("Error", "Treatment ID missing", backgroundColor: Colors.red, colorText: Colors.white);
  //       return;
  //     }
  //
  //     // Common setup
  //     _controller.personNameController.text = GetStorage().read('name') ?? '';
  //     _controller.patientNameController.text = GetStorage().read('PatientName') ?? '';
  //     _controller.selectedValue = "RUNNING";
  //     _controller.followupDateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
  //     _controller.nextFollowupController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
  //
  //     // If Edit mode → Load header data
  //     if (widget.from == "Edit") {
  //        _controller.viewTreatmentFollowupCall(widget.treatmentFollowupID.toString());
  //     }
  //
  //     // Load existing child treatments (for both Add & Edit)
  //     await _controller.getTreatmentFollowUpChildListData(treatId);
  //     _controller.update();
  //     // Clear local list
  //      _controller.treatmentFollowupChildList.clear();
  //     _controller.treatmentChildFollowupSavedList.clear();
  //
  //     // Convert API data → local child list
  //     for (var apiItem in _controller.getTreatmentFollowUpsData) {
  //       final data = apiItem.data![0];
  //      GetStorage().write("TreatmentChildID", data.treatmentChildID.toString());
  //      GetStorage().write("PatientName1", data.patientName.toString());
  //
  //       final child = TreatmentFollowupChildModel(
  //         coSrno: data.treatmentChildID.toString(),
  //         diseaseName: data.diseaseName ?? '',
  //         treatmentType: data.treatmentName ?? '',
  //         termsName: data.termsName ?? '',
  //         medicineDetails: '', // Add later if needed
  //         followupDetails: data.remarks ?? '',
  //         followupDate: data.followUpDate ?? '',
  //         nextFollowupVisitDate: '', // You can calculate or leave blank
  //       );
  //
  //       _controller.treatmentFollowupChildList.add(child);
  //       _controller.treatmentChildFollowupSavedList.add({
  //         "CoSrno": data.treatmentChildID.toString(),
  //         "DiseaseName": data.diseaseName ?? '',
  //         "TreatmentType": data.treatmentName ?? '',
  //         "TermsName": data.termsName ?? '',
  //         "MedicineDetails": '',
  //         "FollowupDetails": data.remarks ?? '',
  //         "FollowupDate": data.followUpDate ?? '',
  //         "NextFollowupVisitDate": '',
  //       });
  //     }
  //     print("API DATA COUNT: ${_controller.getTreatmentFollowUpsData.length}");
  //     print("CHILD LIST COUNT: ${_controller.treatmentFollowupChildList.length}");
  //     print("CHILD LIST COUNT AFTER LOAD: ${_controller.treatmentFollowupChildList.length}");
  //     _controller.update(); // Refresh UI
  //   });
  //
  // }
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final String treatId =
          widget.treatID ?? GetStorage().read("TreatID") ?? "";
      if (treatId.isEmpty) {
        Get.snackbar(
          "Error",
          "Treatment ID missing",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      // Common setup for both Add & Edit
      _controller.personNameController.text = GetStorage().read('name') ?? '';
      // _controller.patientNameController.text = GetStorage().read('PatientName1') ?? '';
      _controller.selectedValue = "RUNNING";
      _controller.followupDateController.text = DateFormat(
        'dd/MM/yyyy',
      ).format(DateTime.now());
      _controller.nextFollowupController.text = DateFormat(
        'dd/MM/yyyy',
      ).format(DateTime.now());
      _controller.patientNameController.clear();
      _controller.diseaseNameController.clear();
      _controller.treatmentNameController.clear();
      _controller.termsNameController.clear();
      _controller.medicineDetailsController.clear();
      _controller.followupDetailsController.clear();

      // === EDIT MODE: Load Header + Child Data ===
      if (widget.from == "Edit") {
        // 1. Load main followup header (status, followUpNo etc)
        _controller.viewTreatmentFollowupCall(widget.treatmentFollowupID!);

        // 2. Load child follow-up entries
        await _controller.getTreatmentFollowUpChildListData(treatId);
      } else {
        // Add mode: just load child data if needed (optional)
        await _controller.getTreatmentFollowUpChildListData(treatId);
      }

      // Clear previous local child list (important for clean state)
      _controller.treatmentFollowupChildList.clear();
      _controller.treatmentChildFollowupSavedList.clear();

      // === Populate child list from API response ===
      if (_controller.getTreatmentFollowUpsData.isNotEmpty) {
        for (var apiItem in _controller.getTreatmentFollowUpsData) {
          final data = apiItem.data![0];
          _controller.patientNameController.text = data.patientName ?? '';

          String coSrno = data.treatmentChildID.toString();

          final child = TreatmentFollowupChildModel(
            coSrno: coSrno,
            diseaseName: data.diseaseName ?? '',
            treatmentType: data.treatmentName ?? '',
            termsName: data.termsName ?? '',
            medicineDetails: "" ?? '',
            followupDetails: data.remarks ?? '',
            followupDate: data.followUpDate ?? '',
            nextFollowupVisitDate: "" ?? '',
          );

          _controller.treatmentFollowupChildList.add(child);
          _controller.treatmentChildFollowupSavedList.add({
            "CoSrno": coSrno,
            "DiseaseName": data.diseaseName ?? '',
            "TreatmentType": data.treatmentName ?? '',
            "TermsName": data.termsName ?? '',
            "MedicineDetails": "" ?? '',
            "FollowupDetails": data.remarks ?? '',
            "FollowupDate": data.followUpDate ?? '',
            "NextFollowupVisitDate": "" ?? '',
          });
        }
      }

      // If in Edit mode, also set header fields from API
      if (widget.from == "Edit" &&
          _controller.getTreatmentFollowUpsByIDList.isNotEmpty) {
        final headerData =
            _controller.getTreatmentFollowUpsByIDList.last.data![0];
        _controller.statusController.text = headerData.status ?? "RUNNING";
        // _controller.followUpNoController.text = headerData.followUpNo ?? "";
        _controller.selectedValue = headerData.status ?? "RUNNING";

        if (!_controller.dropdownValues.contains(_controller.selectedValue)) {
          _controller.selectedValue = "RUNNING";
        }
      }

      _controller.update(); // Trigger UI refresh
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey1,
      appBar: AppBar(
        backgroundColor: AppColors.appColor,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        ),
        title: Text(
          widget.from == "Add"
              ? 'Create Treatment Follow Up'
              : 'Edit Treatment Follow Up',
          style: TextStyle(
            color: AppColors.white,
            fontFamily: "roboto",
            fontSize: Get.width / AppFontsSize.appHeaderTextSize,
          ),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: Get.width / 20,
              vertical: Get.width / 28,
            ),
            child: Column(
              children: [
                _utils.buildLabel("Patient Name"),
                SizedBox(height: Get.width / 44),
                _utils.buildTextField(
                  controller: _controller.patientNameController,
                  hintText: "Patient Name",
                  readOnly: true,
                ),
                SizedBox(height: Get.width / 44),
                // Person Name
                _utils.buildLabel("Person Name"),
                SizedBox(height: Get.width / 44),
                _utils.buildTextField(
                  controller: _controller.personNameController,
                  hintText: "Person Name",
                  readOnly: true,
                ),
                SizedBox(height: Get.width / 44),

                // Child Entry Form (Add/Update)
                Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Add Follow-up Entry",
                          style: TextStyle(
                            fontSize: Get.width / 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: Get.width / 44),
                        _utils.buildLabel("Disease Name"),
                        _utils.buildTextField(
                          controller: _controller.diseaseNameController,
                          hintText: "Disease Name",
                          readOnly: true
                        ),
                        SizedBox(height: Get.width / 44),
                        _utils.buildLabel("Treatment Name"),
                        _utils.buildTextField(
                          controller: _controller.treatmentNameController,
                          hintText: "Treatment Name",
                            readOnly: true
                        ),
                        SizedBox(height: Get.width / 44),
                        _utils.buildLabel("Terms Name"),
                        _utils.buildTextField(
                          controller: _controller.termsNameController,
                          hintText: "Terms Name",
                            readOnly: true
                        ),
                        SizedBox(height: Get.width / 44),
                        _utils.buildLabel("Medicine Details"),
                        _utils.buildTextField(
                          controller: _controller.medicineDetailsController,
                          hintText: "Medicine Details",
                        ),
                        SizedBox(height: Get.width / 44),
                        _utils.buildLabel("Follow-up Details"),
                        _utils.buildTextField(
                          controller: _controller.followupDetailsController,
                          hintText: "Follow-up Details",
                        ),
                        SizedBox(height: Get.width / 44),
                        _utils.buildLabel("Follow-up Date"),
                        _utils.buildTextField(
                          controller: _controller.followupDateController,
                          hintText: "Follow-up Date",
                          readOnly: true,
                          onTap: () => _followUpDate(context),
                        ),
                        SizedBox(height: Get.width / 44),
                        _utils.buildLabel("Next Follow-up Date"),
                        _utils.buildTextField(
                          controller: _controller.nextFollowupController,
                          hintText: "Next Follow-up Date",
                          readOnly: true,
                          onTap: () => _nextFollowUpDate(context),
                        ),
                        SizedBox(height: Get.width / 44),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.appColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: () {
                              // if (_controller.diseaseNameController.text.trim().isEmpty ||
                              //     _controller.treatmentNameController.text.trim().isEmpty ||
                              //     _controller.followupDetailsController.text.trim().isEmpty ||
                              //     _controller.nextFollowupController.text.trim().isEmpty) {
                              //   Get.snackbar("Error", "Fill all fields", backgroundColor: Colors.red, colorText: Colors.white);
                              //   return;
                              // }

                              if (_editingCoSrno == null) {
                                _controller.addFollowupChild(
                                  diseaseName: _controller
                                      .diseaseNameController
                                      .text
                                      .trim(),
                                  treatmentType: _controller
                                      .treatmentNameController
                                      .text
                                      .trim(),
                                  termsName: _controller
                                      .termsNameController
                                      .text
                                      .trim(),
                                  medicineDetails: _controller
                                      .medicineDetailsController
                                      .text
                                      .trim(),
                                  followupDetails: _controller
                                      .followupDetailsController
                                      .text
                                      .trim(),
                                  followupDate:
                                      _controller.followupDateController.text,
                                  nextFollowupVisitDate:
                                      _controller.nextFollowupController.text,
                                );
                              } else {
                                _controller.editFollowupChild(
                                  coSrno: _editingCoSrno!,
                                  diseaseName: _controller
                                      .diseaseNameController
                                      .text
                                      .trim(),
                                  treatmentType: _controller
                                      .treatmentNameController
                                      .text
                                      .trim(),
                                  termsName: _controller
                                      .termsNameController
                                      .text
                                      .trim(),
                                  medicineDetails: _controller
                                      .medicineDetailsController
                                      .text
                                      .trim(),
                                  followupDetails: _controller
                                      .followupDetailsController
                                      .text
                                      .trim(),
                                  followupDate:
                                      _controller.followupDateController.text,
                                  nextFollowupVisitDate:
                                      _controller.nextFollowupController.text,
                                );
                              }

                              _resetChildForm();
                              Get.snackbar(
                                "Success",
                                _editingCoSrno == null
                                    ? "Entry Added"
                                    : "Entry Updated",
                                backgroundColor: Colors.green,
                                colorText: Colors.white,
                              );
                            },
                            child: Text(
                              _editingCoSrno == null
                                  ? "ADD ENTRY"
                                  : "UPDATE ENTRY",
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: Get.width / 44),
                Text(
                  "Follow-up Entries (${_controller.treatmentFollowupChildList.length})",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: Get.width / 44),

                Obx(
                  () => _controller.treatmentFollowupChildList.isEmpty
                      ? const Center(
                          child: Text(
                            "No entries yet",
                            style: TextStyle(color: Colors.grey),
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount:
                              _controller.treatmentFollowupChildList.length,
                          itemBuilder: (context, index) {
                            final child =
                                _controller.treatmentFollowupChildList[index];

                            return Card(
                              elevation: 4,
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              child: ListTile(
                                contentPadding: const EdgeInsets.all(12),
                                leading: CircleAvatar(
                                  backgroundColor: AppColors.appColor,
                                  child: Text(
                                    "${index + 1}",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  "${child.diseaseName} → ${child.treatmentType}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Terms: ${child.termsName}"),
                                    Text(
                                      "Follow-up Date: ${child.followupDate}",
                                    ),
                                    if (child.nextFollowupVisitDate!.isNotEmpty)
                                      Text(
                                        "Next Visit: ${child.nextFollowupVisitDate}",
                                      ),
                                    Text("Remarks: ${child.followupDetails}"),
                                  ],
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(
                                        Icons.edit,
                                        color: Colors.blue,
                                      ),
                                      onPressed: () {
                                        _startEditChild(child);
                                        Get.snackbar(
                                          "Edit Mode",
                                          "Now you can update this entry",
                                          backgroundColor: Colors.blue,
                                        );
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.delete,
                                        color: Colors.red,
                                      ),
                                      onPressed: () {
                                        _controller.deleteFollowupChild(
                                          child.coSrno!,
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
                // Status Dropdown
                Row(
                  children: [
                    Text(
                      "Status: ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Expanded(
                      child: DropdownButton<String>(
                        value: _controller.selectedValue,
                        isExpanded: true,
                        items: _controller.dropdownValues.map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                        onChanged: (newValue) {
                          setState(() {
                            _controller.selectedValue = newValue!;
                          });
                        },
                      ),
                    ),
                  ],
                ),

                SizedBox(height: Get.width / 16),

                // Final SAVE Button
                SizedBox(
                  width: Get.width * 0.7,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.appColor,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () async {
                      if (_controller.personNameController.text
                          .trim()
                          .isEmpty) {
                        Get.snackbar(
                          "Error",
                          "Person Name is required",
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                        );
                        return;
                      }
                      if (_controller.treatmentFollowupChildList.isEmpty) {
                        Get.snackbar(
                          "Error",
                          "Add at least one follow-up entry",
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                        );
                        return;
                      }

                      final connectivity = await Connectivity()
                          .checkConnectivity();
                      if (connectivity == ConnectivityResult.none) {
                        Get.snackbar(
                          "No Internet",
                          "Check your connection",
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                        );
                        return;
                      }

                      if (widget.from == "Add") {
                        _controller.addTreatmentFollowupCall(
                          "0",
                          GetStorage()
                              .read('TreatID')
                              .toString(), //widget.treatID ?? "",
                          GetStorage()
                              .read('TreatmentChildID')
                              .toString(), //widget.treatmentChildID ?? "",
                          GetStorage()
                              .read('PatientName1')
                              .toString(), // widget.patientName ?? "",
                          _controller.personNameController.text.trim(),
                          GetStorage().read('name') ?? "",
                          _controller.selectedValue,
                          widget.followUpNo ?? "0",
                          _controller.treatmentChildFollowupSavedList,
                          "Add",
                        );
                      } else {
                        _controller.editTreatmentFollowupCall(
                          widget.treatmentFollowupID ?? "",
                          widget.treatID ?? "",
                          widget.treatmentChildID ?? "",
                          widget.patientName ?? "",
                          _controller.personNameController.text.trim(),
                          widget.crBy ?? "",
                          _controller.selectedValue,
                          widget.followUpNo ?? "0",
                          _controller.treatmentChildFollowupSavedList,
                          "Edit",
                        );
                      }
                    },
                    child: Text(
                      "SAVE FOLLOW-UP",
                      style: TextStyle(
                        fontSize: Get.width / 22,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: Get.width / 10),
              ],
            ),
          ),

          // Global Loader
          Obx(
            () => _controller.isLoading.value
                ? displayLoader()
                : const SizedBox(),
          ),
        ],
      ),
    );
  }

  Future<void> _followUpDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate1 ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        selectedDate1 = picked;
        _controller.followupDateController.text = DateFormat(
          'dd/MM/yyyy',
        ).format(picked);
      });
    }
  }

  Future<void> _nextFollowUpDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
        _controller.nextFollowupController.text = DateFormat(
          'dd/MM/yyyy',
        ).format(picked);
      });
    }
  }
}
