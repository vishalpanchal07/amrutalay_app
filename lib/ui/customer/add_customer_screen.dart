// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:dropdown_search/dropdown_search.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/scheduler.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
//
// import 'package:badges/badges.dart' as badges;
//
// import '../../common/app_colors.dart';
// import '../../common/app_font_size.dart';
// import '../../common/display_loader.dart';
// import '../../common/utils.dart';
// import '../../controller/customer_controller.dart';
// import 'customer_list_screen.dart';
//
// class AddCustomer extends StatefulWidget {
//   String? from;
//   String? id;
//
//   AddCustomer({
//     Key? key,
//     this.from,
//     this.id,
//   }) : super(key: key);
//
//   @override
//   State<AddCustomer> createState() => _AddCustomerState();
// }
//
// class _AddCustomerState extends State<AddCustomer> {
//   CustomerController customerController = Get.put(CustomerController());
//
//   Utils _utils = Utils();
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     SchedulerBinding.instance.scheduleFrameCallback((_) {
//       if (widget.from == "Edit") {
//         customerController.getStateListData();
//         customerController.viewCustomerCall(widget.id.toString());
//       } else {
//         customerController.getStateListData();
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       canPop: false,
//       onPopInvoked: (didPop) {
//         Get.offAll(CustomerListScreen());
//       },
//       child: Scaffold(
//         backgroundColor: AppColors.grey1,
//         appBar: AppBar(
//           automaticallyImplyLeading: false,
//           backgroundColor: AppColors.appColor,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.vertical(
//               bottom: Radius.circular(30),
//             ),
//           ),
//           leading: IconButton(
//             icon: Icon(Icons.arrow_back),
//             onPressed: () {
//               Get.offAll(CustomerListScreen());
//             },
//           ),
//           centerTitle: true,
//           title: Text(
//             widget.from ==  "Add" ? "Add Party" : "Edit Party",
//             style: TextStyle(
//                 color: AppColors.white,
//                 fontFamily: "roboto",
//                 fontWeight: FontWeight.bold,
//                 fontSize: Get.width / AppFontsSize.appHeaderTextSize),
//           ),
//           iconTheme: IconThemeData(color: Colors.white),
//         ),
//         body: Stack(
//           children: [
//             Column(
//               children: [
//                 if (widget.from == "Add")
//                   Expanded(
//                     child: Obx(() {
//                       if (customerController.isLoading2.value) {
//                         return displayLoader();
//                       } else {
//                         return SingleChildScrollView(
//                           child: Container(
//                             margin: EdgeInsets.only(
//                                 left: Get.width / 20,
//                                 bottom: Get.width / 10,
//                                 top: Get.width / 28,
//                                 right: Get.width / 20),
//                             child: Column(
//                               children: [
//                                 SizedBox(
//                                   height: Get.width / 25,
//                                 ),
//                                 CustomerView(),
//                                 SizedBox(
//                                   height: Get.width / 25,
//                                 ),
//                                 Container(
//                                   width: Get.width / 2,
//                                   decoration: BoxDecoration(
//                                     color: AppColors.appColor,
//                                     borderRadius:
//                                         BorderRadius.circular(Get.width / 30),
//                                   ),
//                                   child: TextButton(
//                                     onPressed: () async {
//                                       if (customerController
//                                           .companyNameController.text.isEmpty) {
//                                         Get.snackbar('Alert',
//                                             'Please Enter Company Name ',
//                                             colorText: AppColors.white,
//                                             mainButton: TextButton(
//                                               onPressed: () {
//                                                 Get.back();
//                                               },
//                                               child: Text(
//                                                 'Close',
//                                                 style: TextStyle(
//                                                     color: AppColors.white,
//                                                     fontWeight:
//                                                         FontWeight.bold),
//                                               ),
//                                             ),
//                                             icon: Icon(Icons.notification_add,
//                                                 color: AppColors.white),
//                                             backgroundColor: Colors.red);
//                                       } else if (customerController.addressController.text.isEmpty) {
//                                         Get.snackbar(
//                                             'Alert',
//                                             'Please Enter Address',
//                                             colorText: AppColors.white,
//                                             mainButton: TextButton(
//                                               onPressed: () {
//                                                 Get.back();
//                                               },
//                                               child: Text(
//                                                 'Close',
//                                                 style: TextStyle(
//                                                     color: AppColors.white,
//                                                     fontWeight: FontWeight.bold),
//                                               ),
//                                             ),
//                                             icon: Icon(Icons.notification_add,
//                                                 color: AppColors.white),
//                                             backgroundColor: Colors.red);
//                                       }           else if (customerController
//                                           .selectedStateID
//                                           .toString()
//                                           .isEmpty) {
//                                         Get.snackbar('Alert',
//                                             'Please Select State Name ',
//                                             colorText: AppColors.white,
//                                             mainButton: TextButton(
//                                               onPressed: () {
//                                                 Get.back();
//                                               },
//                                               child: Text(
//                                                 'Close',
//                                                 style: TextStyle(
//                                                     color: AppColors.white,
//                                                     fontWeight:
//                                                         FontWeight.bold),
//                                               ),
//                                             ),
//                                             icon: Icon(Icons.notification_add,
//                                                 color: AppColors.white),
//                                             backgroundColor: Colors.red);
//                                       } else if (customerController
//                                           .selectedCityID
//                                           .toString()
//                                           .isEmpty) {
//                                         Get.snackbar(
//                                             'Alert', 'Please Select City Name ',
//                                             colorText: AppColors.white,
//                                             mainButton: TextButton(
//                                               onPressed: () {
//                                                 Get.back();
//                                               },
//                                               child: Text(
//                                                 'Close',
//                                                 style: TextStyle(
//                                                     color: AppColors.white,
//                                                     fontWeight:
//                                                         FontWeight.bold),
//                                               ),
//                                             ),
//                                             icon: Icon(Icons.notification_add,
//                                                 color: AppColors.white),
//                                             backgroundColor: Colors.red);
//                                       }  else if (customerController.pinCodeController.text.isEmpty) {
//                                         Get.snackbar(
//                                             'Alert',
//                                             'Please Enter Pin Code',
//                                             colorText: AppColors.white,
//                                             mainButton: TextButton(
//                                               onPressed: () {
//                                                 Get.back();
//                                               },
//                                               child: Text(
//                                                 'Close',
//                                                 style: TextStyle(
//                                                     color: AppColors.white,
//                                                     fontWeight: FontWeight.bold),
//                                               ),
//                                             ),
//                                             icon: Icon(Icons.notification_add,
//                                                 color: AppColors.white),
//                                             backgroundColor: Colors.red);
//                                       }else if (customerController
//                                           .bitController.text
//                                           .toString()
//                                           .isEmpty) {
//                                         Get.snackbar(
//                                             'Alert', 'Please Enter Bit/Location Name ',
//                                             colorText: AppColors.white,
//                                             mainButton: TextButton(
//                                               onPressed: () {
//                                                 Get.back();
//                                               },
//                                               child: Text(
//                                                 'Close',
//                                                 style: TextStyle(
//                                                     color: AppColors.white,
//                                                     fontWeight:
//                                                     FontWeight.bold),
//                                               ),
//                                             ),
//                                             icon: Icon(Icons.notification_add,
//                                                 color: AppColors.white),
//                                             backgroundColor: Colors.red);
//                                       } else {
//                                         var connectivityResult =
//                                             await (Connectivity()
//                                                 .checkConnectivity());
//                                         if (connectivityResult ==
//                                             ConnectivityResult.none) {
//                                           Get.snackbar('Alert',
//                                               'Please check your internet connection.',
//                                               mainButton: TextButton(
//                                                 onPressed: () {
//                                                   Get.back();
//                                                 },
//                                                 child: Text(
//                                                   'Close',
//                                                   style: TextStyle(
//                                                       color: AppColors.white,
//                                                       fontWeight:
//                                                           FontWeight.bold),
//                                                 ),
//                                               ),
//                                               icon: Icon(Icons.notification_add,
//                                                   color: AppColors.white),
//                                               colorText: AppColors.white,
//                                               backgroundColor: Colors.red);
//                                         } else {
//                                           customerController.addCustomerCall(
//                                             customerController
//                                                 .companyNameController.text
//                                                 .toString(),
//                                             customerController
//                                                 .gstNoController.text
//                                                 .toString(),
//                                             customerController
//                                                 .addressController.text
//                                                 .toString(),
//                                             customerController.selectedStateID
//                                                 .toString(),
//                                             customerController.selectedCityID
//                                                 .toString(),
//                                             customerController
//                                                 .mobileNoController.text
//                                                 .toString(),
//                                             customerController
//                                                 .emailController.text
//                                                 .toString(),
//                                             customerController
//                                                 .creditDaysController.text
//                                                 .toString(),
//                                             customerController
//                                                 .pinCodeController.text
//                                                 .toString(),
//                                             customerController.bitController.text.toString(),
//                                           );
//                                         }
//                                       }
//                                     },
//                                     child: Text(
//                                       "SUBMIT",
//                                       style: TextStyle(
//                                         color: AppColors.white,
//                                         fontFamily: "roboto",
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       }
//                     }),
//                   )
//                 else
//                   Expanded(
//                     child: Obx(() {
//                       if (customerController.isLoading2.value &&
//                           customerController.isLoading3.value) {
//                         return displayLoader();
//                       } else {
//                         return SingleChildScrollView(
//                           child: Container(
//                             margin: EdgeInsets.only(
//                                 left: Get.width / 20,
//                                 bottom: Get.width / 10,
//                                 top: Get.width / 28,
//                                 right: Get.width / 20),
//                             child: Column(
//                               children: [
//                                 SizedBox(
//                                   height: Get.width / 25,
//                                 ),
//                                 CustomerView(),
//                                 SizedBox(
//                                   height: Get.width / 25,
//                                 ),
//                                 Container(
//                                   width: Get.width / 2,
//                                   decoration: BoxDecoration(
//                                     color: AppColors.appColor,
//                                     borderRadius:
//                                         BorderRadius.circular(Get.width / 30),
//                                   ),
//                                   child: TextButton(
//                                     onPressed: () async {
//                                       if (customerController
//                                           .companyNameController.text.isEmpty) {
//                                         Get.snackbar('Alert',
//                                             'Please Enter Company Name ',
//                                             colorText: AppColors.white,
//                                             mainButton: TextButton(
//                                               onPressed: () {
//                                                 Get.back();
//                                               },
//                                               child: Text(
//                                                 'Close',
//                                                 style: TextStyle(
//                                                     color: AppColors.white,
//                                                     fontWeight:
//                                                         FontWeight.bold),
//                                               ),
//                                             ),
//                                             icon: Icon(Icons.notification_add,
//                                                 color: AppColors.white),
//                                             backgroundColor: Colors.red);
//                                       } else if (customerController.addressController.text.isEmpty) {
//                                         Get.snackbar(
//                                             'Alert',
//                                             'Please Enter Address',
//                                             colorText: AppColors.white,
//                                             mainButton: TextButton(
//                                               onPressed: () {
//                                                 Get.back();
//                                               },
//                                               child: Text(
//                                                 'Close',
//                                                 style: TextStyle(
//                                                     color: AppColors.white,
//                                                     fontWeight: FontWeight.bold),
//                                               ),
//                                             ),
//                                             icon: Icon(Icons.notification_add,
//                                                 color: AppColors.white),
//                                             backgroundColor: Colors.red);
//                                       }           else if (customerController
//                                           .selectedStateID
//                                           .toString()
//                                           .isEmpty) {
//                                         Get.snackbar('Alert',
//                                             'Please Select State Name ',
//                                             colorText: AppColors.white,
//                                             mainButton: TextButton(
//                                               onPressed: () {
//                                                 Get.back();
//                                               },
//                                               child: Text(
//                                                 'Close',
//                                                 style: TextStyle(
//                                                     color: AppColors.white,
//                                                     fontWeight:
//                                                     FontWeight.bold),
//                                               ),
//                                             ),
//                                             icon: Icon(Icons.notification_add,
//                                                 color: AppColors.white),
//                                             backgroundColor: Colors.red);
//                                       } else if (customerController
//                                           .selectedCityID
//                                           .toString()
//                                           .isEmpty) {
//                                         Get.snackbar(
//                                             'Alert', 'Please Select City Name ',
//                                             colorText: AppColors.white,
//                                             mainButton: TextButton(
//                                               onPressed: () {
//                                                 Get.back();
//                                               },
//                                               child: Text(
//                                                 'Close',
//                                                 style: TextStyle(
//                                                     color: AppColors.white,
//                                                     fontWeight:
//                                                     FontWeight.bold),
//                                               ),
//                                             ),
//                                             icon: Icon(Icons.notification_add,
//                                                 color: AppColors.white),
//                                             backgroundColor: Colors.red);
//                                       }  else if (customerController.pinCodeController.text.isEmpty) {
//                                         Get.snackbar(
//                                             'Alert',
//                                             'Please Enter Pin Code',
//                                             colorText: AppColors.white,
//                                             mainButton: TextButton(
//                                               onPressed: () {
//                                                 Get.back();
//                                               },
//                                               child: Text(
//                                                 'Close',
//                                                 style: TextStyle(
//                                                     color: AppColors.white,
//                                                     fontWeight: FontWeight.bold),
//                                               ),
//                                             ),
//                                             icon: Icon(Icons.notification_add,
//                                                 color: AppColors.white),
//                                             backgroundColor: Colors.red);
//                                       }else if (customerController
//                                           .bitController.text
//                                           .toString()
//                                           .isEmpty) {
//                                         Get.snackbar(
//                                             'Alert', 'Please Enter Bit/Location Name ',
//                                             colorText: AppColors.white,
//                                             mainButton: TextButton(
//                                               onPressed: () {
//                                                 Get.back();
//                                               },
//                                               child: Text(
//                                                 'Close',
//                                                 style: TextStyle(
//                                                     color: AppColors.white,
//                                                     fontWeight:
//                                                     FontWeight.bold),
//                                               ),
//                                             ),
//                                             icon: Icon(Icons.notification_add,
//                                                 color: AppColors.white),
//                                             backgroundColor: Colors.red);
//                                       } else {
//                                         var connectivityResult =
//                                             await (Connectivity()
//                                                 .checkConnectivity());
//                                         if (connectivityResult ==
//                                             ConnectivityResult.none) {
//                                           Get.snackbar('Alert',
//                                               'Please check your internet connection.',
//                                               mainButton: TextButton(
//                                                 onPressed: () {
//                                                   Get.back();
//                                                 },
//                                                 child: Text(
//                                                   'Close',
//                                                   style: TextStyle(
//                                                       color: AppColors.white,
//                                                       fontWeight:
//                                                           FontWeight.bold),
//                                                 ),
//                                               ),
//                                               icon: Icon(Icons.notification_add,
//                                                   color: AppColors.white),
//                                               colorText: AppColors.white,
//                                               backgroundColor: Colors.red);
//                                         } else {
//                                           customerController.editCustomerCall(
//                                             widget.id.toString(),
//                                             customerController
//                                                 .companyNameController.text
//                                                 .toString(),
//                                             customerController
//                                                 .gstNoController.text
//                                                 .toString(),
//                                             customerController
//                                                 .addressController.text
//                                                 .toString(),
//                                             customerController.selectedStateID
//                                                 .toString(),
//                                             customerController.selectedCityID
//                                                 .toString(),
//                                             customerController
//                                                 .mobileNoController.text
//                                                 .toString(),
//                                             customerController
//                                                 .emailController.text
//                                                 .toString(),
//                                             customerController
//                                                 .creditDaysController.text
//                                                 .toString(),
//                                             customerController
//                                                 .pinCodeController.text
//                                                 .toString(),
//                                             customerController.bitController.text.toString(),
//                                           );
//                                         }
//                                       }
//                                     },
//                                     child: Text(
//                                       "SUBMIT",
//                                       style: TextStyle(
//                                         color: AppColors.white,
//                                         fontFamily: "roboto",
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       }
//                     }),
//                   )
//               ],
//             ),
//             Obx(() => (customerController.isLoading.value ||
//                     customerController.isLoading5.value ||
//                     customerController.isLoading3.value)
//                 ? displayLoader()
//                 : Container()),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget CustomerView() {
//     return Column(
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             _utils.buildLabel("Party Name"),
//           ],
//         ),
//         SizedBox(
//           height: Get.width / 25,
//         ),
//         _utils.buildTextField(
//             keyboardType: TextInputType.text,
//             controller: customerController.companyNameController,
//             hintText: "Enter Party name"),
//         SizedBox(
//           height: Get.width / 25,
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             _utils.buildLabel("GST No"),
//           ],
//         ),
//         SizedBox(
//           height: Get.width / 25,
//         ),
//         _utils.buildTextField(
//             keyboardType: TextInputType.text,
//             controller: customerController.gstNoController,
//             hintText: "Enter GST No"),
//         SizedBox(
//           height: Get.width / 25,
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             _utils.buildLabel("Address"),
//           ],
//         ),
//         SizedBox(
//           height: Get.width / 25,
//         ),
//         _utils.buildTextField(
//             keyboardType: TextInputType.text,
//             controller: customerController.addressController,
//             hintText: "Enter  Address"),
//         SizedBox(
//           height: Get.width / 28,
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             _utils.buildLabel("State"),
//           ],
//         ),
//         SizedBox(
//           height: Get.width / 28,
//         ),
//         Row(
//           children: [
//             Expanded(
//               child: DropdownSearch<String>(
//                 items: customerController.stateList
//                     .map((state) => state.data!.first.stateName!)
//                     .toList(),
//                 popupProps:
//                     PopupProps.menu(showSearchBox: true, fit: FlexFit.loose),
//                 dropdownDecoratorProps: DropDownDecoratorProps(
//                   dropdownSearchDecoration: InputDecoration(
//                     filled: true,
//                     fillColor: Colors.white,
//                     contentPadding: EdgeInsets.all(Get.width / 20),
//                     focusedBorder: OutlineInputBorder(
//                       borderSide: BorderSide(color: Colors.transparent),
//                       borderRadius: BorderRadius.circular(Get.width / 28),
//                     ),
//                     enabledBorder: OutlineInputBorder(
//                       borderSide:
//                           BorderSide(width: 1, color: Colors.transparent),
//                       borderRadius: BorderRadius.circular(Get.width / 28),
//                     ),
//                     border: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.transparent),
//                         borderRadius: BorderRadius.circular(Get.width / 28)),
//                   ),
//                   baseStyle: TextStyle(
//                     color:
//                         customerController.selectedState.value == "Select State"
//                             ? AppColors.grey
//                             : AppColors.black,
//                   ),
//                 ),
//                 onChanged: (value) {
//                   customerController.selectedStateID.value =
//                       customerController.stateList
//                           .firstWhere(
//                             (state) => state.data!.first.stateName == value,
//                           )
//                           .data!
//                           .first
//                           .stateID!;
//
//                   print(
//                       "selectedStateID + ${customerController.selectedStateID}");
//
//                   customerController.selectedState.value =
//                       customerController.stateList
//                           .firstWhere(
//                             (state) => state.data!.first.stateName == value,
//                           )
//                           .data!
//                           .first
//                           .stateName!;
//
//                   customerController.getCityListData(
//                       customerController.selectedStateID.toString());
//
//                   customerController.selectedCity.value = "Select City";
//                   customerController.selectedCityID.value = "";
//                 },
//                 selectedItem: customerController.selectedState.value,
//                 itemAsString: (item) => item,
//               ),
//             )
//           ],
//         ),
//         SizedBox(
//           height: Get.width / 28,
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             _utils.buildLabel("City"),
//           ],
//         ),
//         SizedBox(
//           height: Get.width / 28,
//         ),
//         Row(
//           children: [
//             Expanded(
//               child: DropdownSearch<String>(
//                 items: customerController.cityList
//                     .map((city) => city.data!.first.cityName!)
//                     .toList(),
//                 popupProps:
//                     PopupProps.menu(showSearchBox: true, fit: FlexFit.loose),
//                 dropdownDecoratorProps: DropDownDecoratorProps(
//                   dropdownSearchDecoration: InputDecoration(
//                     filled: true,
//                     fillColor: Colors.white,
//                     contentPadding: EdgeInsets.all(Get.width / 20),
//                     focusedBorder: OutlineInputBorder(
//                       borderSide: BorderSide(color: Colors.transparent),
//                       borderRadius: BorderRadius.circular(Get.width / 28),
//                     ),
//                     enabledBorder: OutlineInputBorder(
//                       borderSide:
//                           BorderSide(width: 1, color: Colors.transparent),
//                       borderRadius: BorderRadius.circular(Get.width / 28),
//                     ),
//                     border: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.transparent),
//                         borderRadius: BorderRadius.circular(Get.width / 28)),
//                   ),
//                   baseStyle: TextStyle(
//                     color:
//                         customerController.selectedCity.value == "Select City"
//                             ? AppColors.grey
//                             : AppColors.black,
//                   ),
//                 ),
//                 onChanged: (value) {
//                   customerController.selectedCityID.value =
//                       customerController.cityList
//                           .firstWhere(
//                             (city) => city.data!.first.cityName == value,
//                           )
//                           .data!
//                           .first
//                           .cityID!;
//
//                   print(
//                       "selectedCityID + ${customerController.selectedCityID}");
//
//                   customerController.selectedCity.value =
//                       customerController.cityList
//                           .firstWhere(
//                             (city) => city.data!.first.cityName == value,
//                           )
//                           .data!
//                           .first
//                           .cityName!;
//                 },
//                 selectedItem: customerController.selectedCity.value,
//                 itemAsString: (item) => item,
//               ),
//             )
//           ],
//         ),
//         SizedBox(
//           height: Get.width / 25,
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             _utils.buildLabel("Mobile"),
//           ],
//         ),
//         SizedBox(
//           height: Get.width / 25,
//         ),
//         _utils.buildTextField(
//             keyboardType: TextInputType.number,
//             controller: customerController.mobileNoController,
//             hintText: "Enter Mobile No"),
//         SizedBox(
//           height: Get.width / 25,
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             _utils.buildLabel("Email"),
//           ],
//         ),
//         SizedBox(
//           height: Get.width / 25,
//         ),
//         _utils.buildTextField(
//             keyboardType: TextInputType.text,
//             controller: customerController.emailController,
//             hintText: "Enter Email id"),
//         SizedBox(
//           height: Get.width / 25,
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             _utils.buildLabel("PinCode"),
//           ],
//         ),
//         SizedBox(
//           height: Get.width / 25,
//         ),
//         _utils.buildTextField(
//             keyboardType: TextInputType.text,
//             controller: customerController.pinCodeController,
//             hintText: "Enter PinCode"),
//         SizedBox(
//           height: Get.width / 25,
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             _utils.buildLabel("Bit / Location"),
//           ],
//         ),
//         SizedBox(
//           height: Get.width / 25,
//         ),
//         _utils.buildTextField(
//             // keyboardType: TextInputType.number,
//             controller: customerController.bitController,
//             hintText: "Enter Bit / Location"),
//       ],
//     );
//   }
// }
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:badges/badges.dart' as badges;

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../common/utils.dart';
import '../../controller/customer_controller.dart';
import '../../controller/visit_conrtroller.dart';
import 'customer_list_screen.dart';

class AddCustomer extends StatefulWidget {
  String? from;
  String? id;

  AddCustomer({
    Key? key,
    this.from,
    this.id,
  }) : super(key: key);

  @override
  State<AddCustomer> createState() => _AddCustomerState();
}

class _AddCustomerState extends State<AddCustomer>     {
  CustomerController customerController = Get.put(CustomerController());
  VisitController visitController = Get.put(VisitController());
  Utils _utils = Utils();
  final FocusNode _zoneFocus = FocusNode();
  final FocusNode _bitFocus = FocusNode();
  final FocusNode _partyNameFocus = FocusNode();
  final FocusNode _gstNoFocus = FocusNode();
  final FocusNode _addressFocus = FocusNode();
  final FocusNode _stateFocus = FocusNode();
  final FocusNode _cityFocus = FocusNode();
  final FocusNode _mobileFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _pinCodeFocus = FocusNode();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (widget.from == "Edit") {
        customerController.getStateListData();
        customerController.viewCustomerCall(widget.id.toString());
        visitController.getBitListData(); // Fetch bit/location data
      } else {
        customerController.getStateListData();
        visitController.getBitListData(); // Fetch bit/location data
      }
    },);
    // SchedulerBinding.instance.scheduleFrameCallback((_) {
    //
    // });
  }
  @override
  void dispose() {
    _zoneFocus.dispose();
    _bitFocus.dispose();
    _partyNameFocus.dispose();
    _gstNoFocus.dispose();
    _addressFocus.dispose();
    _stateFocus.dispose();
    _cityFocus.dispose();
    _mobileFocus.dispose();
    _emailFocus.dispose();
    _pinCodeFocus.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        Get.offAll(CustomerListScreen());
      },
      child: Scaffold(
        backgroundColor: AppColors.grey1,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.appColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(30),
            ),
          ),
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios),
            onPressed: () {
              Get.offAll(CustomerListScreen());
            },
          ),
          centerTitle: true,
          title: Text(
            widget.from == "Add" ? "Add Disease" : "Edit Disease",
            style: TextStyle(
                color: AppColors.white,
                fontFamily: "roboto",
                fontWeight: FontWeight.bold,
                fontSize: Get.width / AppFontsSize.appHeaderTextSize),
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        body: Stack(
          children: [
            Column(
              children: [
                if (widget.from == "Add")
                  Expanded(
                    child: Obx(() {
                      if (customerController.isLoading2.value) {
                        return displayLoader();
                      } else {
                        return SingleChildScrollView(
                          child: Container(
                            margin: EdgeInsets.only(
                                left: Get.width / 20,
                                bottom: Get.width / 10,
                                top: Get.width / 28,
                                right: Get.width / 20),
                            child: Column(
                              children: [
                                SizedBox(height: Get.width / 25),
                                CustomerView(),
                                SizedBox(height: Get.width / 10),
                                Container(
                                  width: Get.width / 2,
                                  decoration: BoxDecoration(
                                    color: AppColors.appColor,
                                    borderRadius:
                                    BorderRadius.circular(Get.width / 30),
                                  ),
                                  child: TextButton(
                                    onPressed: () async {
                                      if (customerController
                                          .companyNameController.text.isEmpty) {
                                        Get.snackbar('Alert',
                                            'Please Enter Company Name',
                                            colorText: AppColors.white,
                                            mainButton: TextButton(
                                              onPressed: Get.back,
                                              child: Text(
                                                'Close',
                                                style: TextStyle(
                                                    color: AppColors.white,
                                                    fontWeight:
                                                    FontWeight.bold),
                                              ),
                                            ),
                                            icon: Icon(Icons.notification_add,
                                                color: AppColors.white),
                                            backgroundColor: Colors.red);
                                      } else if (customerController
                                          .addressController.text.isEmpty) {
                                        Get.snackbar('Alert',
                                            'Please Enter Address',
                                            colorText: AppColors.white,
                                            mainButton: TextButton(
                                              onPressed: Get.back,
                                              child: Text(
                                                'Close',
                                                style: TextStyle(
                                                    color: AppColors.white,
                                                    fontWeight:
                                                    FontWeight.bold),
                                              ),
                                            ),
                                            icon: Icon(Icons.notification_add,
                                                color: AppColors.white),
                                            backgroundColor: Colors.red);
                                      } else if (customerController
                                          .selectedStateID
                                          .toString()
                                          .isEmpty) {
                                        Get.snackbar('Alert',
                                            'Please Select State Name',
                                            colorText: AppColors.white,
                                            mainButton: TextButton(
                                              onPressed: Get.back,
                                              child: Text(
                                                'Close',
                                                style: TextStyle(
                                                    color: AppColors.white,
                                                    fontWeight:
                                                    FontWeight.bold),
                                              ),
                                            ),
                                            icon: Icon(Icons.notification_add,
                                                color: AppColors.white),
                                            backgroundColor: Colors.red);
                                      } else if (customerController
                                          .selectedCityID
                                          .toString()
                                          .isEmpty) {
                                        Get.snackbar('Alert',
                                            'Please Select City Name',
                                            colorText: AppColors.white,
                                            mainButton: TextButton(
                                              onPressed: Get.back,
                                              child: Text(
                                                'Close',
                                                style: TextStyle(
                                                    color: AppColors.white,
                                                    fontWeight:
                                                    FontWeight.bold),
                                              ),
                                            ),
                                            icon: Icon(Icons.notification_add,
                                                color: AppColors.white),
                                            backgroundColor: Colors.red);
                                      } else if (customerController
                                          .pinCodeController.text.isEmpty) {
                                        Get.snackbar('Alert',
                                            'Please Enter Pin Code',
                                            colorText: AppColors.white,
                                            mainButton: TextButton(
                                              onPressed: Get.back,
                                              child: Text(
                                                'Close',
                                                style: TextStyle(
                                                    color: AppColors.white,
                                                    fontWeight:
                                                    FontWeight.bold),
                                              ),
                                            ),
                                            icon: Icon(Icons.notification_add,
                                                color: AppColors.white),
                                            backgroundColor: Colors.red);
                                      } else if (customerController
                                          .bitController.text.isEmpty) {
                                        Get.snackbar('Alert',
                                            'Please Enter Bit/Location Name',
                                            colorText: AppColors.white,
                                            mainButton: TextButton(
                                              onPressed: Get.back,
                                              child: Text(
                                                'Close',
                                                style: TextStyle(
                                                    color: AppColors.white,
                                                    fontWeight:
                                                    FontWeight.bold),
                                              ),
                                            ),
                                            icon: Icon(Icons.notification_add,
                                                color: AppColors.white),
                                            backgroundColor: Colors.red);
                                      } else {
                                        var connectivityResult =
                                        await Connectivity()
                                            .checkConnectivity();
                                        if (connectivityResult ==
                                            ConnectivityResult.none) {
                                          Get.snackbar('Alert',
                                              'Please check your internet connection.',
                                              mainButton: TextButton(
                                                onPressed: Get.back,
                                                child: Text(
                                                  'Close',
                                                  style: TextStyle(
                                                      color: AppColors.white,
                                                      fontWeight:
                                                      FontWeight.bold),
                                                ),
                                              ),
                                              icon: Icon(Icons.notification_add,
                                                  color: AppColors.white),
                                              colorText: AppColors.white,
                                              backgroundColor: Colors.red);
                                        } else {
                                          customerController.addCustomerCall(
                                            customerController
                                                .companyNameController.text,
                                            customerController
                                                .gstNoController.text,
                                            customerController
                                                .addressController.text,
                                            customerController.selectedStateID
                                                .toString(),
                                            customerController.selectedCityID
                                                .toString(),
                                            customerController
                                                .mobileNoController.text,
                                            customerController
                                                .emailController.text,
                                            customerController
                                                .creditDaysController.text,
                                            customerController
                                                .pinCodeController.text,
                                            customerController.bitController.text,
                                          );
                                        }
                                      }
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
                else
                  Expanded(
                    child: Obx(() {
                      if (customerController.isLoading2.value &&
                          customerController.isLoading3.value) {
                        return displayLoader();
                      } else {
                        return SingleChildScrollView(
                          child: Container(
                            margin: EdgeInsets.only(
                                left: Get.width / 20,
                                bottom: Get.width / 10,
                                top: Get.width / 28,
                                right: Get.width / 20),
                            child: Column(
                              children: [
                                SizedBox(height: Get.width / 25),
                                CustomerView(),
                                SizedBox(height: Get.width / 25),
                                Container(
                                  width: Get.width / 2,
                                  decoration: BoxDecoration(
                                    color: AppColors.appColor,
                                    borderRadius:
                                    BorderRadius.circular(Get.width / 30),
                                  ),
                                  child: TextButton(
                                    onPressed: () async {
                                      if (customerController
                                          .companyNameController.text.isEmpty) {
                                        Get.snackbar('Alert',
                                            'Please Enter Company Name',
                                            colorText: AppColors.white,
                                            mainButton: TextButton(
                                              onPressed: Get.back,
                                              child: Text(
                                                'Close',
                                                style: TextStyle(
                                                    color: AppColors.white,
                                                    fontWeight:
                                                    FontWeight.bold),
                                              ),
                                            ),
                                            icon: Icon(Icons.notification_add,
                                                color: AppColors.white),
                                            backgroundColor: Colors.red);
                                      } else if (customerController
                                          .addressController.text.isEmpty) {
                                        Get.snackbar('Alert',
                                            'Please Enter Address',
                                            colorText: AppColors.white,
                                            mainButton: TextButton(
                                              onPressed: Get.back,
                                              child: Text(
                                                'Close',
                                                style: TextStyle(
                                                    color: AppColors.white,
                                                    fontWeight:
                                                    FontWeight.bold),
                                              ),
                                            ),
                                            icon: Icon(Icons.notification_add,
                                                color: AppColors.white),
                                            backgroundColor: Colors.red);
                                      } else if (customerController
                                          .selectedStateID
                                          .toString()
                                          .isEmpty) {
                                        Get.snackbar('Alert',
                                            'Please Select State Name',
                                            colorText: AppColors.white,
                                            mainButton: TextButton(
                                              onPressed: Get.back,
                                              child: Text(
                                                'Close',
                                                style: TextStyle(
                                                    color: AppColors.white,
                                                    fontWeight:
                                                    FontWeight.bold),
                                              ),
                                            ),
                                            icon: Icon(Icons.notification_add,
                                                color: AppColors.white),
                                            backgroundColor: Colors.red);
                                      } else if (customerController
                                          .selectedCityID
                                          .toString()
                                          .isEmpty) {
                                        Get.snackbar('Alert',
                                            'Please Select City Name',
                                            colorText: AppColors.white,
                                            mainButton: TextButton(
                                              onPressed: Get.back,
                                              child: Text(
                                                'Close',
                                                style: TextStyle(
                                                    color: AppColors.white,
                                                    fontWeight:
                                                    FontWeight.bold),
                                              ),
                                            ),
                                            icon: Icon(Icons.notification_add,
                                                color: AppColors.white),
                                            backgroundColor: Colors.red);
                                      } else if (customerController
                                          .pinCodeController.text.isEmpty) {
                                        Get.snackbar('Alert',
                                            'Please Enter Pin Code',
                                            colorText: AppColors.white,
                                            mainButton: TextButton(
                                              onPressed: Get.back,
                                              child: Text(
                                                'Close',
                                                style: TextStyle(
                                                    color: AppColors.white,
                                                    fontWeight:
                                                    FontWeight.bold),
                                              ),
                                            ),
                                            icon: Icon(Icons.notification_add,
                                                color: AppColors.white),
                                            backgroundColor: Colors.red);
                                      } else if (customerController
                                          .bitController.text.isEmpty) {
                                        Get.snackbar('Alert',
                                            'Please Enter Bit/Location Name',
                                            colorText: AppColors.white,
                                            mainButton: TextButton(
                                              onPressed: Get.back,
                                              child: Text(
                                                'Close',
                                                style: TextStyle(
                                                    color: AppColors.white,
                                                    fontWeight:
                                                    FontWeight.bold),
                                              ),
                                            ),
                                            icon: Icon(Icons.notification_add,
                                                color: AppColors.white),
                                            backgroundColor: Colors.red);
                                      } else {
                                        var connectivityResult =
                                        await Connectivity()
                                            .checkConnectivity();
                                        if (connectivityResult ==
                                            ConnectivityResult.none) {
                                          Get.snackbar('Alert',
                                              'Please check your internet connection.',
                                              mainButton: TextButton(
                                                onPressed: Get.back,
                                                child: Text(
                                                  'Close',
                                                  style: TextStyle(
                                                      color: AppColors.white,
                                                      fontWeight:
                                                      FontWeight.bold),
                                                ),
                                              ),
                                              icon: Icon(Icons.notification_add,
                                                  color: AppColors.white),
                                              colorText: AppColors.white,
                                              backgroundColor: Colors.red);
                                        } else {
                                          customerController.editCustomerCall(
                                            widget.id.toString(),
                                            customerController
                                                .companyNameController.text,
                                            customerController
                                                .gstNoController.text,
                                            customerController
                                                .addressController.text,
                                            customerController.selectedStateID
                                                .toString(),
                                            customerController.selectedCityID
                                                .toString(),
                                            customerController
                                                .mobileNoController.text,
                                            customerController
                                                .emailController.text,
                                            customerController
                                                .creditDaysController.text,
                                            customerController
                                                .pinCodeController.text,
                                            customerController.bitController.text,
                                          );
                                        }
                                      }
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
                              ],
                            ),
                          ),
                        );
                      }
                    }),
                  )
              ],
            ),
            Obx(() => (customerController.isLoading.value ||
                customerController.isLoading5.value ||
                customerController.isLoading3.value ||
                visitController.isLoading4.value)
                ? displayLoader()
                : Container()),
          ],
        ),
      ),
    );
  }

  Widget CustomerView() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _utils.buildLabel("Party Name"),
          ],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
            keyboardType: TextInputType.text,
            controller: customerController.companyNameController,
            focusNode: _partyNameFocus,
            onSubmitted: (_) {
              FocusScope.of(context).requestFocus(_gstNoFocus);
            },
            textInputAction: TextInputAction.next,
            hintText: "Enter Party name"),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _utils.buildLabel("GST No"),
          ],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
            keyboardType: TextInputType.text,
            controller: customerController.gstNoController,
            focusNode: _gstNoFocus,
            onSubmitted: (_) {
              FocusScope.of(context).requestFocus(_addressFocus);
            },
            textInputAction: TextInputAction.next,
            hintText: "Enter GST No"),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _utils.buildLabel("Address"),
          ],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
            keyboardType: TextInputType.text,
            controller: customerController.addressController,
            focusNode: _addressFocus,
            onSubmitted: (_) {
              FocusScope.of(context).requestFocus(_stateFocus);
            },
            textInputAction: TextInputAction.next,
            hintText: "Enter Address"),
        SizedBox(height: Get.width / 28),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _utils.buildLabel("State"),
          ],
        ),
        SizedBox(height: Get.width / 28),
        Row(
          children: [
            Expanded(
              child: DropdownSearch<String>(
                items: customerController.stateList
                    .map((state) => state.data!.first.stateName!)
                    .toList(),
                popupProps:
                PopupProps.menu(showSearchBox: true, fit: FlexFit.loose),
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
                      borderSide:
                      BorderSide(width: 1, color: Colors.transparent),
                      borderRadius: BorderRadius.circular(Get.width / 28),
                    ),
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.transparent),
                        borderRadius: BorderRadius.circular(Get.width / 28)),
                  ),
                  baseStyle: TextStyle(
                    color:
                    customerController.selectedState.value == "Select State"
                        ? AppColors.grey
                        : AppColors.black,
                  ),
                ),
                onChanged: (value) {
                  customerController.selectedStateID.value =
                  customerController.stateList
                      .firstWhere(
                        (state) => state.data!.first.stateName == value,
                  )
                      .data!
                      .first
                      .stateID!.toString();

                  print("selectedStateID + ${customerController.selectedStateID}");

                  customerController.selectedState.value =
                  customerController.stateList
                      .firstWhere(
                        (state) => state.data!.first.stateName == value,
                  )
                      .data!
                      .first
                      .stateName!;

                  customerController.getCityListData(
                      customerController.selectedStateID.toString());

                  customerController.selectedCity.value = "Select City";
                  customerController.selectedCityID.value = "";
                  FocusScope.of(context).requestFocus(_cityFocus);
                },
                selectedItem: customerController.selectedState.value,
                itemAsString: (item) => item,
              ),
            )
          ],
        ),
        SizedBox(height: Get.width / 28),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _utils.buildLabel("City"),
          ],
        ),
        SizedBox(height: Get.width / 28),
        Row(
          children: [
            Expanded(
              child: DropdownSearch<String>(
                items: customerController.cityList
                    .map((city) => city.data!.first.cityName!)
                    .toList(),
                popupProps:
                PopupProps.menu(showSearchBox: true, fit: FlexFit.loose),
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
                      borderSide:
                      BorderSide(width: 1, color: Colors.transparent),
                      borderRadius: BorderRadius.circular(Get.width / 28),
                    ),
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.transparent),
                        borderRadius: BorderRadius.circular(Get.width / 28)),
                  ),
                  baseStyle: TextStyle(
                    color:
                    customerController.selectedCity.value == "Select City"
                        ? AppColors.grey
                        : AppColors.black,
                  ),
                ),
                onChanged: (value) {
                  customerController.selectedCityID.value =
                  customerController.cityList
                      .firstWhere(
                        (city) => city.data!.first.cityName == value,
                  )
                      .data!
                      .first
                      .cityID!.toString();

                  print("selectedCityID + ${customerController.selectedCityID}");
                  FocusScope.of(context).requestFocus(_mobileFocus);

                  customerController.selectedCity.value =
                  customerController.cityList
                      .firstWhere(
                        (city) => city.data!.first.cityName == value,
                  )
                      .data!
                      .first
                      .cityName!;
                },

                selectedItem: customerController.selectedCity.value,
                itemAsString: (item) => item,
              ),
            )
          ],
        ),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _utils.buildLabel("Mobile"),
          ],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
            keyboardType: TextInputType.number,
            controller: customerController.mobileNoController,
            focusNode: _mobileFocus,
            onSubmitted: (_) {
              FocusScope.of(context).requestFocus(_emailFocus);
            },
            textInputAction: TextInputAction.next, // Ensures "Next" key on mobile
            hintText: "Enter Mobile No"),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _utils.buildLabel("Email"),
          ],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
            keyboardType: TextInputType.text,
            controller: customerController.emailController,
            focusNode: _emailFocus,
            onSubmitted: (_) {
              FocusScope.of(context).requestFocus(_pinCodeFocus);
            },
            textInputAction: TextInputAction.next, // Ensures "Next" key on mobile
            hintText: "Enter Email id"),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _utils.buildLabel("PinCode"),
          ],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
            keyboardType: TextInputType.number,
            controller: customerController.pinCodeController,
            focusNode: _pinCodeFocus,
            onSubmitted: (_) {
              FocusScope.of(context).unfocus(); // Unfocus at the last field
            },
            textInputAction: TextInputAction.done, // Shows "Done" key on mobile
            hintText: "Enter PinCode"),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _utils.buildLabel("Bit / Location"),
          ],
        ),
        SizedBox(height: Get.width / 25),
        Container(
          width: Get.width / 1.1,
          // margin: EdgeInsets.symmetric(
          //     horizontal: Get.width / 24, vertical: Get.width / 88),
          child: TypeAheadField<String>(
            suggestionsCallback: (pattern) async {
              return visitController.getBitModel
                  .map((bit) => bit.data!.first.bit!)
                  .where((bitName) =>
                  bitName.toLowerCase().contains(pattern.toLowerCase()))
                  .toList();
            },
            itemBuilder: (context, suggestion) {
              return ListTile(
                title: Text(suggestion),
              );
            },
            onSelected: (suggestion) {
              customerController.bitController.text = suggestion;
            },
            builder: (context, controller, focusNode) {
              return TextField(
                controller: customerController.bitController,
                focusNode: focusNode,
                decoration: InputDecoration(
                  filled: true,
                  hintText: "Bit / Location",
                  fillColor: AppColors.white,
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

            // suggestionsBoxDecoration: SuggestionsBoxDecoration(
            //   constraints: BoxConstraints(
            //     maxHeight: Get.height / 3.5,
            //     minWidth: Get.width / 8,
            //   ),
            // ),
            // noItemsFoundBuilder: (context) => Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: Text("No locations found"),
            // ),
          ),
        ),
      ],
    );
  }
}