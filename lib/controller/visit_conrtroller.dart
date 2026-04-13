//
// import 'dart:io';
// import 'package:NexaNatural_flutter/controller/timer_controller.dart';
// import 'package:NexaNatural_flutter/model/get_Bit_List_Model.dart';
// import 'package:NexaNatural_flutter/model/get_CompanyBy_BitList_Model.dart';
// import 'package:NexaNatural_flutter/ui/visit/select_CompanyBit_List.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:intl/intl.dart';
// import '../api/api_call.dart';
// import '../common/app_colors.dart';
// import '../model/add_visit_details_model.dart';
// import '../model/add_visit_image_model.dart';
// import '../model/add_visit_model.dart';
// import '../model/customer_list_model.dart';
// import '../model/get_visit_list_model.dart';
// import '../model/manager-along_person_model.dart';
// import '../model/search_visit_model.dart';
// import '../model/update_visit_model.dart';
// import '../model/visit_type_model.dart';
// import '../ui/dashboard/dashbaord_screen.dart';
// import 'dasboard_controller.dart';
//
// class VisitController extends GetxController {
//   TimerController timerController = Get.put(TimerController());
//
//   RxList<VisitTypeModel> visitTypeModel = <VisitTypeModel>[].obs;
//   late Future<VisitTypeModel> visitTypeObs;
//
//   RxList<ManagerAlongPersonModel> managerAlongPersonModel = <ManagerAlongPersonModel>[].obs;
//   late Future<ManagerAlongPersonModel> managerAlongPersonObs;
//
//   RxList<CustomerListModel> customerListModel = <CustomerListModel>[].obs;
//   late Future<CustomerListModel> customerListObs;
//
//   RxList<AddVisitModel> addVisitModel = <AddVisitModel>[].obs;
//   late Future<AddVisitModel> addVisitObs;
//
//   RxList<UpdateVisitModel> updateVisitModel = <UpdateVisitModel>[].obs;
//   late Future<UpdateVisitModel> updateVisitObs;
//
//   RxList<SearchVisitModel> searchVisitModel = <SearchVisitModel>[].obs;
//   late Future<SearchVisitModel> searchVisitObs;
//
//   RxList<GetVisitListModel> getVisitMonthModel = <GetVisitListModel>[].obs;
//   late Future<GetVisitListModel> getVisitMonthObs;
//
//   RxList<AddVisitImageModel> addVisitImage = <AddVisitImageModel>[].obs;
//   late Future<AddVisitImageModel> addVisitImageObs;
//
//   RxList<GetBitModel> getBitModel = <GetBitModel>[].obs;
//   late Future<GetBitModel> getBitObs;
//
//   RxList<GetCompanyByBitListModel> getCompanyByBitListModel = <GetCompanyByBitListModel>[].obs;
//   late Future<GetCompanyByBitListModel> getCompanyByBitListObs;
//
//   TextEditingController fromDateController = TextEditingController();
//   TextEditingController toDateController = TextEditingController();
//
//   DashBoardController _dashBoardController = Get.put(DashBoardController());
//   var visitStartTimes = <String, DateTime>{}.obs;
//   String getFormattedStartTime(String companyId) {
//     final startTime = visitStartTimes[companyId];
//     if (startTime != null) {
//       return DateFormat('hh:mm a').format(startTime);
//     }
//     return '';
//   }
//   var isLoading = false.obs;
//   var isLoading1 = false.obs;
//   var isLoading2 = false.obs;
//   var isLoading3 = false.obs;
//   var isLoading4 = false.obs;
//   var isLoading5 = false.obs;
//
//   final RxString selectCustomerName = "".obs;
//   final RxString selectVisitTypeName = "".obs;
//   final RxString selectManagerUserName = "".obs;
//   final RxString selectCustomerID = "".obs;
//   final RxString selectVisitTypeID = "".obs;
//   final RxString selectManagerUserID = "".obs;
//   final RxString selectBit = "".obs;
//   final RxString selectBitID = "".obs;
//   DateTime? selectedDate;
//   DateTime? selectedDate1;
//
//   bool isLoading_search = false;
//   bool order = false;
//   var IsNoOrder = 0;
//   // String? visit_entry_id;
//   String image = "";
//   File? selectedFile;
//   var endVisitID;
//   var visitStatus = <String, bool>{}.obs;
//   var visitEndedStatus = <String, bool>{}.obs;
//   var orderStatus = <String, bool>{}.obs;
//   var activeVisitCompanyId = ''.obs; // Track the active visit
//   late final RxString visit_entry_id = ''.obs; // Change from String? to RxString
//   @override
//   void onInit() {
//     super.onInit();
//     loadVisitStates(); // Load persisted visit states
//   }
//   void loadVisitStates() {
//     final storage = GetStorage();
//     final lastResetDate = storage.read<String>('lastResetDate');
//     final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
//
//     // Reset states if it's a new day
//     if (lastResetDate != today) {
//       resetAllVisitStates();
//       storage.write('lastResetDate', today);
//     }
//     // Helper function to convert Map<String, dynamic> to Map<String, bool>
//     Map<String, bool> convertToBoolMap(Map<String, dynamic>? map) {
//       if (map == null) return {};
//       return map.map((key, value) => MapEntry(key, value is bool ? value : false));
//     }
//
//     // Read and convert stored maps
//     final storedVisitStatus = convertToBoolMap(storage.read<Map<String, dynamic>>('visitStatus'));
//     final storedVisitEndedStatus = convertToBoolMap(storage.read<Map<String, dynamic>>('visitEndedStatus'));
//     final storedOrderStatus = convertToBoolMap(storage.read<Map<String, dynamic>>('orderStatus'));
//     final storedActiveVisit = storage.read<String>('activeVisitCompanyId') ?? '';
//     final storedVisitStartTimes = storage.read<Map<String, dynamic>>('visitStartTimes') ?? {};
//     final storedVisitEntryId = storage.read<String>('visitEntryId') ?? ''; // Load visit_entry_id
//
//     // Assign to Rx variables
//     visitStatus.value = storedVisitStatus;
//     visitEndedStatus.value = storedVisitEndedStatus;
//     orderStatus.value = storedOrderStatus;
//     activeVisitCompanyId.value = storedActiveVisit;
//     visit_entry_id.value = storedVisitEntryId; // Assign to reactive variable
//
//     // Restore visitStartTimes from stored ISO8601 strings
//     visitStartTimes.value = storedVisitStartTimes.map((key, value) {
//       try {
//         return MapEntry(key, DateTime.parse(value.toString()));
//       } catch (e) {
//         print("Error parsing DateTime for key $key: $value");
//         return MapEntry(key, DateTime.now());
//       }
//     });
//     if (activeVisitCompanyId.value.isNotEmpty) {
//       final companyId = activeVisitCompanyId.value;
//       if (!visitStatus.containsKey(companyId) ||
//           visitStatus[companyId] != true ||
//           visitEndedStatus[companyId] == true ||
//           visit_entry_id.value.isEmpty) {
//         // Invalid active visit: clear it
//         activeVisitCompanyId.value = '';
//         visit_entry_id.value = '';
//         visitStartTimes.remove(companyId);
//         visitStatus.remove(companyId);
//         visitEndedStatus.remove(companyId);
//         orderStatus.remove(companyId);
//         saveVisitStates();
//       }
//     }
//
//     // Fetch backend data if not already loaded
//     if (getCompanyByBitListModel.isEmpty && selectBit.value.isNotEmpty) {
//        getCompanyBitListData(selectBit.value);
//     }
//
//     // Sync with backend data
//     // for (var company in getCompanyByBitListModel) {
//     //   String companyId = company.data!.first.comId.toString();
//     //   bool isVisitedToday = company.data!.first.isVisitedToday == "True";
//     //   String? backendVisitEntryId = company.data!.first.visitEntryID?.toString();
//     //
//     //   // If no active visit locally, use backend data
//     //   if (activeVisitCompanyId.value != companyId) {
//     //     if (isVisitedToday && backendVisitEntryId != null && backendVisitEntryId.isNotEmpty) {
//     //       visitStatus[companyId] = true;
//     //       visitEndedStatus[companyId] = true; // Assume ended unless active
//     //       visitStartTimes.remove(companyId);
//     //     } else {
//     //       resetVisitState(companyId);
//     //     }
//     //   } else {
//     //     // Active visit: ensure consistency
//     //     visitStatus[companyId] = true;
//     //     visitEndedStatus[companyId] = false;
//     //     if (backendVisitEntryId != null && backendVisitEntryId.isNotEmpty) {
//     //       visit_entry_id.value = backendVisitEntryId;
//     //     } else {
//     //       // Backend doesn't confirm active visit: clear it
//     //       resetVisitState(companyId);
//     //       activeVisitCompanyId.value = '';
//     //       visit_entry_id.value = '';
//     //     }
//     //   }
//     // }
//     for (var company in getCompanyByBitListModel) {
//       String companyId = company.data!.first.comId.toString();
//       bool isVisitedToday = company.data!.first.isVisitedToday ?? false;
//
//       if (isVisitedToday) {
//         visitStatus[companyId] = true;
//         visitEndedStatus[companyId] = true;
//         orderStatus[companyId] = true;
//         visitStartTimes.remove(companyId);
//
//         if (activeVisitCompanyId.value == companyId) {
//           activeVisitCompanyId.value = '';
//           visit_entry_id.value = '';
//         }
//       } else {
//         // ✅ Backend says not visited → all fresh
//         visitStatus[companyId] = false;
//         visitEndedStatus[companyId] = false;
//         orderStatus[companyId] = false;
//
//         // ✅ Must clear active visit if backend says NOT visited
//         if (activeVisitCompanyId.value == companyId) {
//           activeVisitCompanyId.value = '';
//           visit_entry_id.value = '';
//         }
//       }
//     }
//
// // ✅ ✅ GLOBAL FIX → If NO company is active, clear activeVisitCompanyId
//     if (!visitStatus.containsValue(true) && !visitStartTimes.keys.contains(activeVisitCompanyId.value)) {
//       activeVisitCompanyId.value = '';
//       visit_entry_id.value = '';
//     }
//
//
//
//     // for (var company in getCompanyByBitListModel) {
//     //   String companyId = company.data!.first.comId.toString();
//     //   bool isVisitedToday = company.data!.first.isVisitedToday == true;
//     //
//     //   if (isVisitedToday) {
//     //     // Force ended state
//     //     visitStatus[companyId] = true;
//     //     visitEndedStatus[companyId] = true;
//     //     orderStatus[companyId] = true;
//     //     visitStartTimes.remove(companyId);
//     //     if (activeVisitCompanyId.value == companyId) {
//     //       activeVisitCompanyId.value = '';
//     //       visit_entry_id.value = '';
//     //     }
//     //   }
//     // }
//     saveVisitStates();
//
//     // If no valid active visit exists, ensure all states are clear
//     if (activeVisitCompanyId.value.isEmpty) {
//       visitStartTimes.clear();
//       visit_entry_id.value = '';
//     }
//
//     saveVisitStates();
//     update();
//     print("Loaded activeVisitCompanyId: ${activeVisitCompanyId.value}");
//
//     print("Loaded visitStatus: ${visitStatus.value}");
//     print("Loaded visitStartTimes: ${visitStartTimes.value}");
//     print("Loaded visitEntryId: ${visit_entry_id.value}");
//   }
//
//   void saveVisitStates() {
//     final storage = GetStorage();
//     storage.write('visitStatus', visitStatus.value);
//     storage.write('visitEndedStatus', visitEndedStatus.value);
//     storage.write('orderStatus', orderStatus.value);
//     storage.write('activeVisitCompanyId', activeVisitCompanyId.value);
//     storage.write(
//       'visitStartTimes',
//       visitStartTimes.map((key, value) => MapEntry(key, value.toIso8601String())),
//     );
//     storage.write('visitEntryId', visit_entry_id.value); // Persist visit_entry_id
//   }
//   void resetVisitState(String companyId) {
//     visitStatus.remove(companyId);
//     visitEndedStatus.remove(companyId);
//     orderStatus.remove(companyId);
//     visitStartTimes.remove(companyId);
//     if (activeVisitCompanyId.value == companyId) {
//       activeVisitCompanyId.value = '';
//     }
//     saveVisitStates();
//     update();
//   }
//
//   // Reset all visit states
//   void resetAllVisitStates() {
//     visitStatus.clear();
//     visitEndedStatus.clear();
//     orderStatus.clear();
//     activeVisitCompanyId.value = '';
//     visitStartTimes.clear();
//     visit_entry_id.value = '';
//     GetStorage().write('visitEntryId', '');
//     GetStorage().write('EndVisitID', '');
//     saveVisitStates();
//     update();
//   }
//
//   void markVisitStarted(String companyId) {
//     if (activeVisitCompanyId.value.isNotEmpty) {
//       Get.snackbar(
//         'Alert',
//         'Please end the current visit before starting a new one.',
//         colorText: AppColors.white,
//         backgroundColor: AppColors.appColor,
//       );
//       return;
//     }
//     visitStatus[companyId] = true;
//     visitEndedStatus[companyId] = false;
//     activeVisitCompanyId.value = companyId;
//     visitStartTimes[companyId] = DateTime.now(); // Record start time
//     saveVisitStates();
//     update();
//   }
//
//   // void markVisitEnded(String companyId) {
//   //   visitEndedStatus[companyId] = true;
//   //   visitStatus[companyId] = true;
//   //   // if (activeVisitCompanyId.value == companyId) {
//   //   //   activeVisitCompanyId.value = '';
//   //   // }
//   //   activeVisitCompanyId.value = '';
//   //   visitStartTimes.remove(companyId); // Clear start time
//   //   visit_entry_id.value = '';
//   //   saveVisitStates();
//   //   update();
//   // }
//   void markVisitEnded(String companyId) {
//     visitEndedStatus[companyId] = true;
//     visitStatus[companyId] = true;
//     activeVisitCompanyId.value = '';
//     visitStartTimes.remove(companyId);
//     visit_entry_id.value = '';
//     saveVisitStates();
//     update();
//   }
//   void markOrderPlaced(String companyId) {
//     orderStatus[companyId] = true;
//     saveVisitStates();
//     update();
//   }
//
//   bool isVisitStarted(String companyId) => visitStatus[companyId] ?? false;
//   bool isVisitEnded(String companyId) => visitEndedStatus[companyId] ?? false;
//   bool isOrderPlaced(String companyId) => orderStatus[companyId] ?? false;
//
//   void setBitID(String bitID) {
//     selectBitID.value = bitID;
//     GetStorage().write('BitID', selectBitID.value);
//     print("selectBitID + ${selectBitID.value}");
//   }
//
//
//   void addVisitCall(AddVisitDetailsModel addVisitDetailsModel) {
//     isLoading(true);
//     addVisitObs = APICall().addVisitResponse(addVisitDetailsModel.visitDetails!);
//     addVisitObs.then((value) {
//       addVisitModel.clear();
//       addVisitModel.add(value);
//       isLoading(false);
//       update();
//       if (value.status == 200) {
//         visit_entry_id.value = value.data![0].visitEntryID.toString() ?? ''; // Set reactive variable
//         markVisitStarted(GetStorage().read("CustomerID"));
//         // Get.snackbar('Alert', "Visit Started Successfully",
//         //     mainButton: TextButton(
//         //       onPressed: () => Get.back(),
//         //       child: Text(
//         //         'Close',
//         //         style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
//         //       ),
//         //     ),
//         //     icon: Icon(Icons.notification_add, color: AppColors.white),
//         //     colorText: AppColors.white,
//         //     backgroundColor: Colors.green);
//         if (addVisitDetailsModel.SelectFile != null) {
//           addVisitImageCall(addVisitDetailsModel.SelectFile!, visit_entry_id.value);
//         } else {
//           timerController.startTimer();
//           Get.snackbar('Alert', "Visit Started Successfully",
//               mainButton: TextButton(
//                 onPressed: () => Get.back(),
//                 child: Text(
//                   'Close',
//                   style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               icon: Icon(Icons.notification_add, color: AppColors.white),
//               colorText: AppColors.white,
//               backgroundColor: Colors.green);
//           getCompanyBitListData(selectBit.value);
//           Get.back();
//         }
//       } else {
//         Get.snackbar('Alert', value.message.toString(),
//             colorText: AppColors.white, backgroundColor: Colors.red);
//       }
//     });
//   }
//   void addVisitImageCall(File? data, String? id) {
//     isLoading(true);
//     addVisitImageObs = APICall().addVisitImageResponse(data, id);
//     addVisitImageObs.then((value) {
//       addVisitImage.clear();
//       addVisitImage.add(value);
//       isLoading(false);
//       update();
//       if (value.status == 200) {
//         timerController.startTimer();
//         Get.snackbar('Alert', "Visit Started Successfully",
//             mainButton: TextButton(
//               onPressed: () => Get.back(),
//               child: Text(
//                 'Close',
//                 style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
//               ),
//             ),
//             icon: Icon(Icons.notification_add, color: AppColors.white),
//             colorText: AppColors.white,
//             backgroundColor: Colors.green);
//         GetStorage().write("id", "");
//         getCompanyBitListData(selectBit.value);
//         Get.off(() => CompanyListScreen(selectedBit: selectBit.value));
//       } else {
//         Get.snackbar('Alert', value.message.toString(),
//             mainButton: TextButton(
//               onPressed: () => Get.back(),
//               child: Text(
//                 'Close',
//                 style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
//               ),
//             ),
//             icon: Icon(Icons.notification_add, color: AppColors.white),
//             colorText: AppColors.white,
//             backgroundColor: Colors.red);
//         GetStorage().write("id", "");
//       }
//     });
//   }
//   // void addVisitCall(AddVisitDetailsModel addVisitDetailsModel) {
//   //   isLoading(true);
//   //   addVisitObs = APICall().addVisitResponse(addVisitDetailsModel.visitDetails!);
//   //   addVisitObs.then((value) {
//   //     addVisitModel.clear();
//   //     addVisitModel.add(value);
//   //     isLoading(false);
//   //     update();
//   //     if (value.status.toString() == "200") {
//   //       visit_entry_id = value.visitEntryID!.toString();
//   //       markVisitStarted(GetStorage().read("CustomerID"));
//   //       if (addVisitDetailsModel.SelectFile != null) {
//   //         addVisitImageCall(addVisitDetailsModel.SelectFile!, visit_entry_id);
//   //       } else {
//   //         timerController.startTimer();
//   //         Get.snackbar('Alert', "Visit Started Successfully",
//   //             mainButton: TextButton(
//   //               onPressed: () => Get.back(),
//   //               child: Text(
//   //                 'Close',
//   //                 style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
//   //               ),
//   //             ),
//   //             icon: Icon(Icons.notification_add, color: AppColors.white),
//   //             colorText: AppColors.white,
//   //             backgroundColor: Colors.green);
//   //         getCompanyBitListData(selectBit.value);
//   //         Get.back(); // Changed to Get.back() to return to the previous screen
//   //       }
//   //     } else {
//   //       Get.snackbar('Alert', value.message.toString(),
//   //           colorText: AppColors.white, backgroundColor: Colors.red);
//   //     }
//   //   });
//   // }
//   void updateVisitCall(String visitEntryID, String visitDetails, String customerID, String managerUserID, String nextFollowupDate) {
//     print("Using visitEntryID: $visitEntryID"); // Debug log
//     // if (visitEntryID.isEmpty) {
//     //   Get.snackbar('Error', 'Visit Entry ID is missing',
//     //       colorText: AppColors.white, backgroundColor: Colors.red);
//     //   return;
//     // }
//     String effectiveVisitEntryId = visitEntryID.isNotEmpty
//         ? visitEntryID
//         : (GetStorage().read("EndVisitID") ?? visit_entry_id.value);
//
//     if (effectiveVisitEntryId.isEmpty) {
//       Get.snackbar('Error', 'Visit Entry ID is missing',
//           colorText: AppColors.white, backgroundColor: Colors.red);
//       return;
//     }
//     isLoading(true);
//     updateVisitObs = APICall().updateVisitResponse(effectiveVisitEntryId, visitDetails, customerID, managerUserID, nextFollowupDate);
//     updateVisitObs.then((value) {
//       updateVisitModel.clear();
//       updateVisitModel.add(value);
//       isLoading(false);
//       update();
//       if (value.status == 200) {
//         timerController.resetTimer();
//         Get.snackbar(
//           'Alert',
//           "Visit Ended Successfully",
//           mainButton: TextButton(
//             onPressed: () => Get.back(),
//             child: Text(
//               'Close',
//               style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
//             ),
//           ),
//           icon: Icon(Icons.notification_add, color: AppColors.black),
//           colorText: AppColors.white,
//           backgroundColor: Colors.green,
//           duration: Duration(seconds: 3), // Ensure snackbar stays visible
//         );
//         markVisitEnded(customerID);
//         visit_entry_id.value = '';
//         saveVisitStates();
//         getCompanyBitListData(selectBit.value);
//         // Navigator.of(Get.overlayContext!).pop();
//         // Navigator.of(Get.context!).canPop();
//       } else {
//         Get.snackbar(
//           'Alert',
//           value.message?.toString() ?? "Failed to end visit",
//           mainButton: TextButton(
//             onPressed: () => Get.back(),
//             child: Text(
//               'Close',
//               style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
//             ),
//           ),
//           icon: Icon(Icons.notification_add, color: AppColors.white),
//           colorText: AppColors.white,
//           backgroundColor: Colors.red,
//           duration: Duration(seconds: 3),
//         );
//       }
//     }).catchError((error) {
//       isLoading(false);
//       update();
//       print("Error in updateVisitCall: $error"); // Debug log
//       Get.snackbar(
//         'Error',
//         'An error occurred while ending the visit: $error',
//         colorText: AppColors.white,
//         backgroundColor: Colors.red,
//         duration: Duration(seconds: 3),
//       );
//     });
//   }
//   // void updateVisitCall(String visitEntryID, String visitDetails, String customerID, String managerUserID, String nextFollowupDate) {
//   //   if (visitEntryID.isEmpty) {
//   //     Get.snackbar('Error', 'Visit Entry ID is missing',
//   //         colorText: AppColors.white, backgroundColor: Colors.red);
//   //     return;
//   //   }
//   //   isLoading(true);
//   //   updateVisitObs = APICall().updateVisitResponse(visitEntryID, visitDetails, customerID, managerUserID, nextFollowupDate);
//   //   updateVisitObs.then((value) {
//   //     updateVisitModel.clear();
//   //     updateVisitModel.add(value);
//   //     isLoading(false);
//   //     update();
//   //     if (value.status.toString() == "200") {
//   //       timerController.resetTimer();
//   //       Get.snackbar('Alert', "Visit Ended Successfully",
//   //           mainButton: TextButton(
//   //             onPressed: () => Get.back(),
//   //             child: Text(
//   //               'Close',
//   //               style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
//   //             ),
//   //           ),
//   //           icon: Icon(Icons.notification_add, color: AppColors.white),
//   //           colorText: AppColors.white,
//   //           backgroundColor: Colors.green);
//   //       markVisitEnded(customerID);
//   //       getCompanyBitListData(selectBit.value);
//   //       Get.back(); // Changed to Get.back() to return to the previous screen
//   //     } else {
//   //       Get.snackbar('Alert', value.message.toString(),
//   //           mainButton: TextButton(
//   //             onPressed: () => Get.back(),
//   //             child: Text(
//   //               'Close',
//   //               style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
//   //             ),
//   //           ),
//   //           icon: Icon(Icons.notification_add, color: AppColors.white),
//   //           colorText: AppColors.white,
//   //           backgroundColor: Colors.red);
//   //     }
//   //   });
//   // }
//
//   getVisitTypeListData() async {
//     isLoading2(true);
//     visitTypeObs = APICall().visitTypeListResponse();
//     visitTypeObs.then((value) {
//       visitTypeModel.clear();
//       if (value.data != null) {
//         visitTypeModel.addAll(value.data!.map((data) => VisitTypeModel(data: [data])));
//       }
//       isLoading2(false);
//       update();
//     });
//   }
//
//   getManagerAlongPersonListData() async {
//     isLoading3(true);
//     managerAlongPersonObs = APICall().managerAlongPersonResponse();
//     managerAlongPersonObs.then((value) {
//       managerAlongPersonModel.clear();
//       if (value.data != null) {
//         managerAlongPersonModel.addAll(
//             value.data!.map((data) => ManagerAlongPersonModel(data: [data])));
//       }
//       isLoading3(false);
//       update();
//     });
//   }
//
//   searchVisitData(String? fromDate, String? toDate, String customerID) async {
//     isLoading(true);
//     searchVisitModel.clear();
//     searchVisitObs = APICall().searchVisitsResponse(fromDate, toDate, customerID);
//     searchVisitObs.then((value) {
//       if (value.data != null) {
//         searchVisitModel.addAll(value.data!.map((data) => SearchVisitModel(data: [data])));
//       }
//       isLoading(false);
//       update();
//     });
//   }
//
//   getVisitMonthListData(String? month, String? year, String type) async {
//     isLoading(true);
//     getVisitMonthModel.clear();
//     getVisitMonthObs = APICall().visitMonthListResponse(month, year, type);
//     getVisitMonthObs.then((value) {
//       if (value.data != null) {
//         getVisitMonthModel.addAll(value.data!.map((data) => GetVisitListModel(data: [data])));
//       }
//       isLoading(false);
//       update();
//     });
//   }
//
//   void setCustomerID(String customerID) {
//     selectCustomerID.value = customerID;
//     GetStorage().write('CustomerID', selectCustomerID.value);
//     print("CustomerID + ${selectCustomerID.value}");
//   }
//
//   void setSelectedVisitID(String visitTypeID) {
//     selectVisitTypeID.value = visitTypeID;
//     GetStorage().write('VisitTypeID', selectVisitTypeID.value);
//   }
//
//   void setSelectManagerUserID(String managerUserID) {
//     selectManagerUserID.value = managerUserID;
//     GetStorage().write('ManagerUserID', selectManagerUserID.value);
//   }
//
//   // getCustomerListData(String companyName) async {
//   //   isLoading1(true);
//   //   customerListObs = APICall().customerListResponse(companyName);
//   //   customerListObs.then((value) {
//   //     customerListModel.clear();
//   //     if (value.data != null) {
//   //       customerListModel.addAll(value.data!.map((data) => CustomerListModel(data: [data])));
//   //     }
//   //     isLoading1(false);
//   //     update();
//   //   });
//   // }
//
//   getBitListData() async {
//     isLoading4(true);
//     getBitObs = APICall().getBitResponse();
//     getBitObs.then((value) {
//       getBitModel.clear();
//       if (value.data != null) {
//         getBitModel.addAll(value.data!.map((data) => GetBitModel(data: [data])));
//       }
//       isLoading4(false);
//       update();
//     });
//   }
//
//   getCompanyBitListData(String bit) async {
//     isLoading5(true);
//     getCompanyByBitListObs = APICall().getCompanyByBitResponse(bit);
//     getCompanyByBitListObs.then((value) {
//       getCompanyByBitListModel.clear();
//       if (value.data != null) {
//         getCompanyByBitListModel.addAll(
//             value.data!.map((data) => GetCompanyByBitListModel(data: [data])));
//       }
//       isLoading5(false);
//       update();
//     });
//   }
//   void onLogout() {
//     // Validate active visit before saving
//     if (activeVisitCompanyId.value.isNotEmpty) {
//       final companyId = activeVisitCompanyId.value;
//       if (!visitStatus.containsKey(companyId) || visitStatus[companyId] != true ||
//           visitEndedStatus[companyId] == true || visit_entry_id.value.isEmpty) {
//         resetAllVisitStates();
//       } else {
//         saveVisitStates();
//       }
//     } else {
//       saveVisitStates();
//     }
//   }
// }

import 'dart:io';
import 'package:amrutalay/controller/timer_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../model/add_visit_details_model.dart';
import '../model/add_visit_image_model.dart';
import '../model/add_visit_model.dart';
import '../model/customer_list_model.dart';
import '../model/get_Bit_List_Model.dart';
import '../model/get_CompanyBy_BitList_Model.dart';
import '../model/get_visit_list_model.dart';
import '../model/manager-along_person_model.dart';
import '../model/search_visit_model.dart';
import '../model/update_visit_model.dart';
import '../model/visit_type_model.dart';
import '../ui/dashboard/dashbaord_screen.dart';
import 'dasboard_controller.dart';

class VisitController extends GetxController {
  TimerController timerController = Get.put(TimerController());

  RxList<VisitTypeModel> visitTypeModel = <VisitTypeModel>[].obs;
  late Future<VisitTypeModel> visitTypeObs;

  RxList<ManagerAlongPersonModel> managerAlongPersonModel = <ManagerAlongPersonModel>[].obs;
  late Future<ManagerAlongPersonModel> managerAlongPersonObs;

  RxList<CustomerListModel> customerListModel = <CustomerListModel>[].obs;
  late Future<CustomerListModel> customerListObs;

  RxList<AddVisitModel> addVisitModel = <AddVisitModel>[].obs;
  late Future<AddVisitModel> addVisitObs;

  RxList<UpdateVisitModel> updateVisitModel = <UpdateVisitModel>[].obs;
  late Future<UpdateVisitModel> updateVisitObs;

  RxList<SearchVisitModel> searchVisitModel = <SearchVisitModel>[].obs;
  late Future<SearchVisitModel> searchVisitObs;

  RxList<GetVisitListModel> getVisitMonthModel = <GetVisitListModel>[].obs;
  late Future<GetVisitListModel> getVisitMonthObs;

  RxList<AddVisitImageModel> addVisitImage = <AddVisitImageModel>[].obs;
  late Future<AddVisitImageModel> addVisitImageObs;

  RxList<GetBitModel> getBitModel = <GetBitModel>[].obs;
  late Future<GetBitModel> getBitObs;

  RxList<GetCompanyByBitListModel> getCompanyByBitListModel = <GetCompanyByBitListModel>[].obs;
  late Future<GetCompanyByBitListModel> getCompanyByBitListObs;

  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();

  DashBoardController _dashBoardController = Get.put(DashBoardController());
  var visitStartTimes = <String, DateTime>{}.obs;
  String getFormattedStartTime(String companyId) {
    final startTime = visitStartTimes[companyId];
    if (startTime != null) {
      return DateFormat('hh:mm a').format(startTime);
    }
    return '';
  }
  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var isLoading2 = false.obs;
  var isLoading3 = false.obs;
  var isLoading4 = false.obs;
  var isLoading5 = false.obs;
  var endVisitID;

  final RxString selectCustomerName = "".obs;
  final RxString selectVisitTypeName = "".obs;
  final RxString selectManagerUserName = "".obs;
  final RxString selectCustomerID = "".obs;
  final RxString selectVisitTypeID = "".obs;
  final RxString selectManagerUserID = "".obs;
  final RxString selectBit = "".obs;
  final RxString selectBitID = "".obs;
  DateTime? selectedDate;
  DateTime? selectedDate1;

  bool isLoading_search = false;
  bool order = false;
  var IsNoOrder = 0;
  // String? visit_entry_id;
  String image = "";
  File? selectedFile;

  var visitStatus = <String, bool>{}.obs;
  var visitEndedStatus = <String, bool>{}.obs;
  var orderStatus = <String, bool>{}.obs;
  var activeVisitCompanyId = ''.obs; // Track the active visit
  late final RxString visit_entry_id = ''.obs; // Change from String? to RxString
  @override
  void onInit() {
    super.onInit();
    loadVisitStates(); // Load persisted visit states
  }
  // void loadVisitStates() {
  //   final storage = GetStorage();
  //   final lastResetDate = storage.read<String>('lastResetDate');
  //   final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
  //
  //   // Reset states if it's a new day
  //   if (lastResetDate != today) {
  //     resetAllVisitStates();
  //     storage.write('lastResetDate', today);
  //   }
  //   // Helper function to convert Map<String, dynamic> to Map<String, bool>
  //   Map<String, bool> convertToBoolMap(Map<String, dynamic>? map) {
  //     if (map == null) return {};
  //     return map.map((key, value) => MapEntry(key, value is bool ? value : false));
  //   }
  //
  //   // Read and convert stored maps
  //   final storedVisitStatus = convertToBoolMap(storage.read<Map<String, dynamic>>('visitStatus'));
  //   final storedVisitEndedStatus = convertToBoolMap(storage.read<Map<String, dynamic>>('visitEndedStatus'));
  //   final storedOrderStatus = convertToBoolMap(storage.read<Map<String, dynamic>>('orderStatus'));
  //   final storedActiveVisit = storage.read<String>('activeVisitCompanyId') ?? '';
  //   final storedVisitStartTimes = storage.read<Map<String, dynamic>>('visitStartTimes') ?? {};
  //   final storedVisitEntryId = storage.read<String>('visitEntryId') ?? ''; // Load visit_entry_id
  //
  //   // Assign to Rx variables
  //   visitStatus.value = storedVisitStatus;
  //   visitEndedStatus.value = storedVisitEndedStatus;
  //   orderStatus.value = storedOrderStatus;
  //   activeVisitCompanyId.value = storedActiveVisit;
  //   visit_entry_id.value = storedVisitEntryId; // Assign to reactive variable
  //
  //   // Restore visitStartTimes from stored ISO8601 strings
  //   visitStartTimes.value = storedVisitStartTimes.map((key, value) {
  //     try {
  //       return MapEntry(key, DateTime.parse(value.toString()));
  //     } catch (e) {
  //       print("Error parsing DateTime for key $key: $value");
  //       return MapEntry(key, DateTime.now());
  //     }
  //   });
  //   if (activeVisitCompanyId.value.isNotEmpty) {
  //     final companyId = activeVisitCompanyId.value;
  //     if (!visitStatus.containsKey(companyId) ||
  //         visitStatus[companyId] != true ||
  //         visitEndedStatus[companyId] == true ||
  //         visit_entry_id.value.isEmpty) {
  //       // Invalid active visit: clear it
  //       activeVisitCompanyId.value = '';
  //       visit_entry_id.value = '';
  //       visitStartTimes.remove(companyId);
  //       visitStatus.remove(companyId);
  //       visitEndedStatus.remove(companyId);
  //       orderStatus.remove(companyId);
  //       saveVisitStates();
  //     }
  //   }
  //
  //   // Fetch backend data if not already loaded
  //   if (getCompanyByBitListModel.isEmpty && selectBit.value.isNotEmpty) {
  //      getCompanyBitListData(selectBit.value);
  //   }
  //
  //   // Sync with backend data
  //   for (var company in getCompanyByBitListModel) {
  //     String companyId = company.data!.first.comId.toString();
  //     bool isVisitedToday = company.data!.first.isVisitedToday == "True";
  //     String? backendVisitEntryId = company.data!.first.visitEntryID?.toString();
  //
  //     // If no active visit locally, use backend data
  //     if (activeVisitCompanyId.value != companyId) {
  //       if (isVisitedToday && backendVisitEntryId != null && backendVisitEntryId.isNotEmpty) {
  //         visitStatus[companyId] = true;
  //         visitEndedStatus[companyId] = true; // Assume ended unless active
  //         visitStartTimes.remove(companyId);
  //       } else {
  //         resetVisitState(companyId);
  //       }
  //     } else {
  //       // Active visit: ensure consistency
  //       visitStatus[companyId] = true;
  //       visitEndedStatus[companyId] = false;
  //       if (backendVisitEntryId != null && backendVisitEntryId.isNotEmpty) {
  //         visit_entry_id.value = backendVisitEntryId;
  //       } else {
  //         // Backend doesn't confirm active visit: clear it
  //         resetVisitState(companyId);
  //         activeVisitCompanyId.value = '';
  //         visit_entry_id.value = '';
  //       }
  //     }
  //   }
  //
  //   // If no valid active visit exists, ensure all states are clear
  //   if (activeVisitCompanyId.value.isEmpty) {
  //     visitStartTimes.clear();
  //     visit_entry_id.value = '';
  //   }
  //
  //   saveVisitStates();
  //   update();
  //   print("Loaded activeVisitCompanyId: ${activeVisitCompanyId.value}");
  //
  //   print("Loaded visitStatus: ${visitStatus.value}");
  //   print("Loaded visitStartTimes: ${visitStartTimes.value}");
  //   print("Loaded visitEntryId: ${visit_entry_id.value}");
  // }
  void loadVisitStates() {
    final storage = GetStorage();
    final lastResetDate = storage.read<String>('lastResetDate');
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    // Reset states if it's a new day
    if (lastResetDate != today) {
      resetAllVisitStates();
      storage.write('lastResetDate', today);
    }
    // Helper function to convert Map<String, dynamic> to Map<String, bool>
    Map<String, bool> convertToBoolMap(Map<String, dynamic>? map) {
      if (map == null) return {};
      return map.map((key, value) => MapEntry(key, value is bool ? value : false));
    }

    // Read and convert stored maps
    final storedVisitStatus = convertToBoolMap(storage.read<Map<String, dynamic>>('visitStatus'));
    final storedVisitEndedStatus = convertToBoolMap(storage.read<Map<String, dynamic>>('visitEndedStatus'));
    final storedOrderStatus = convertToBoolMap(storage.read<Map<String, dynamic>>('orderStatus'));
    final storedActiveVisit = storage.read<String>('activeVisitCompanyId') ?? '';
    final storedVisitStartTimes = storage.read<Map<String, dynamic>>('visitStartTimes') ?? {};
    final storedVisitEntryId = storage.read<String>('visitEntryId') ?? ''; // Load visit_entry_id

    // Assign to Rx variables
    visitStatus.value = storedVisitStatus;
    visitEndedStatus.value = storedVisitEndedStatus;
    orderStatus.value = storedOrderStatus;
    activeVisitCompanyId.value = storedActiveVisit;
    visit_entry_id.value = storedVisitEntryId; // Assign to reactive variable

    // Restore visitStartTimes from stored ISO8601 strings
    visitStartTimes.value = storedVisitStartTimes.map((key, value) {
      try {
        return MapEntry(key, DateTime.parse(value.toString()));
      } catch (e) {
        print("Error parsing DateTime for key $key: $value");
        return MapEntry(key, DateTime.now());
      }
    });
    if (activeVisitCompanyId.value.isNotEmpty) {
      final companyId = activeVisitCompanyId.value;
      if (!visitStatus.containsKey(companyId) ||
          visitStatus[companyId] != true ||
          visitEndedStatus[companyId] == true ||
          visit_entry_id.value.isEmpty) {
        // Invalid active visit: clear it
        activeVisitCompanyId.value = '';
        visit_entry_id.value = '';
        visitStartTimes.remove(companyId);
        visitStatus.remove(companyId);
        visitEndedStatus.remove(companyId);
        orderStatus.remove(companyId);
        saveVisitStates();
      }
    }

    // Fetch backend data if not already loaded
    if (getCompanyByBitListModel.isEmpty && selectBit.value.isNotEmpty) {
      getCompanyBitListData(selectBit.value);
    }

    // === REPLACE THE ENTIRE SYNC LOOP IN loadVisitStates() ===
    for (var company in getCompanyByBitListModel) {
      String companyId = company.data!.first.comId.toString();
      bool isVisitedToday = company.data!.first.isVisitedToday ?? false;
      String? backendVisitEntryId = company.data!.first.visitEntryID?.toString();

      // CRITICAL: If this is the ACTIVE visit locally, PRESERVE IT
      if (activeVisitCompanyId.value == companyId) {
        // Keep local active state
        visitStatus[companyId] = true;
        visitEndedStatus[companyId] = false;
        if (backendVisitEntryId != null && backendVisitEntryId.isNotEmpty) {
          visit_entry_id.value = backendVisitEntryId;
        }
        continue; // Skip backend override
      }

      // For non-active companies: sync with backend
      if (isVisitedToday) {
        visitStatus[companyId] = true;
        visitEndedStatus[companyId] = true;
        orderStatus[companyId] = true;
        visitStartTimes.remove(companyId);
      } else {
        resetVisitState(companyId);
      }
    }

// GLOBAL: If no active visit, clear timer-related data
    if (activeVisitCompanyId.value.isEmpty) {
      visitStartTimes.clear();
    }

// ✅ ✅ GLOBAL FIX → If NO company is active, clear activeVisitCompanyId
    if (!visitStatus.containsValue(true) && !visitStartTimes.keys.contains(activeVisitCompanyId.value)) {
      activeVisitCompanyId.value = '';
      visit_entry_id.value = '';
    }




    saveVisitStates();

    // If no valid active visit exists, ensure all states are clear
    if (activeVisitCompanyId.value.isEmpty) {
      visitStartTimes.clear();
      visit_entry_id.value = '';
    }

    saveVisitStates();
    update();
    print("Loaded activeVisitCompanyId: ${activeVisitCompanyId.value}");

    print("Loaded visitStatus: ${visitStatus.value}");
    print("Loaded visitStartTimes: ${visitStartTimes.value}");
    print("Loaded visitEntryId: ${visit_entry_id.value}");
  }
  void saveVisitStates() {
    final storage = GetStorage();
    storage.write('visitStatus', visitStatus.value);
    storage.write('visitEndedStatus', visitEndedStatus.value);
    storage.write('orderStatus', orderStatus.value);
    storage.write('activeVisitCompanyId', activeVisitCompanyId.value);
    storage.write(
      'visitStartTimes',
      visitStartTimes.map((key, value) => MapEntry(key, value.toIso8601String())),
    );
    storage.write('visitEntryId', visit_entry_id.value); // Persist visit_entry_id
  }
  void resetVisitState(String companyId) {
    visitStatus.remove(companyId);
    visitEndedStatus.remove(companyId);
    orderStatus.remove(companyId);
    visitStartTimes.remove(companyId);
    if (activeVisitCompanyId.value == companyId) {
      activeVisitCompanyId.value = '';
    }
    saveVisitStates();
    update();
  }


  void resetAllVisitStates() {
    visitStatus.clear();
    visitEndedStatus.clear();
    orderStatus.clear();
    activeVisitCompanyId.value = '';
    visitStartTimes.clear();
    visit_entry_id.value = '';
    GetStorage().write('visitEntryId', '');
    GetStorage().write('EndVisitID', '');
    saveVisitStates();
    update();
  }

  void markVisitStarted(String companyId) {
    if (activeVisitCompanyId.value.isNotEmpty && activeVisitCompanyId.value != companyId) {
      Get.snackbar('Alert', 'Please end the current visit first.');
      return;
    }
    visitStatus[companyId] = true;
    visitEndedStatus[companyId] = false;
    activeVisitCompanyId.value = companyId;
    visitStartTimes[companyId] = DateTime.now();
    saveVisitStates();
    update();
  }
  void markVisitEnded(String companyId) {
    visitEndedStatus[companyId] = true;
    visitStatus[companyId] = true;
    activeVisitCompanyId.value = '';
    visitStartTimes.remove(companyId);
    visit_entry_id.value = '';
    saveVisitStates();
    update();
  }


  void markOrderPlaced(String companyId) {
    orderStatus[companyId] = true;
    saveVisitStates();
    update();
  }

  bool isVisitStarted(String companyId) => visitStatus[companyId] ?? false;
  bool isVisitEnded(String companyId) => visitEndedStatus[companyId] ?? false;
  bool isOrderPlaced(String companyId) => orderStatus[companyId] ?? false;

  void setBitID(String bitID) {
    selectBitID.value = bitID;
    GetStorage().write('BitID', selectBitID.value);
    print("selectBitID + ${selectBitID.value}");
  }

  void addVisitImageCall(File? data, String? id) {
    isLoading(true);
    addVisitImageObs = APICall().addVisitImageResponse(data, id);
    addVisitImageObs.then((value) {
      addVisitImage.clear();
      addVisitImage.add(value);
      isLoading(false);
      update();
      if (value.status == 200) {
        timerController.startTimer();
        Get.snackbar('Alert', "Visit Started Successfully",
            mainButton: TextButton(
              onPressed: () => Get.back(),
              child: Text(
                'Close',
                style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.green);
        GetStorage().write("id", "");
        getCompanyBitListData(selectBit.value);
        // Get.off(() => CompanyListScreen(selectedBit: selectBit.value));
      } else {
        Get.snackbar('Alert', value.message.toString(),
            mainButton: TextButton(
              onPressed: () => Get.back(),
              child: Text(
                'Close',
                style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
        GetStorage().write("id", "");
      }
    });
  }
  void addVisitCall(AddVisitDetailsModel addVisitDetailsModel) {
    isLoading(true);
    addVisitObs = APICall().addVisitResponse(addVisitDetailsModel.visitDetails!);
    addVisitObs.then((value) {
      addVisitModel.clear();
      addVisitModel.add(value);
      isLoading(false);
      update();
      if (value.status == 200) {
        visit_entry_id.value = value.data![0].visitEntryID.toString() ?? ''; // Set reactive variable
        markVisitStarted(GetStorage().read("CustomerID"));
        // Get.snackbar('Alert', "Visit Started Successfully",
        //     mainButton: TextButton(
        //       onPressed: () => Get.back(),
        //       child: Text(
        //         'Close',
        //         style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        //       ),
        //     ),
        //     icon: Icon(Icons.notification_add, color: AppColors.white),
        //     colorText: AppColors.white,
        //     backgroundColor: Colors.green);
        if (addVisitDetailsModel.SelectFile != null) {
          addVisitImageCall(addVisitDetailsModel.SelectFile!, visit_entry_id.value);
        } else {
          timerController.startTimer();
          Get.snackbar('Alert', "Visit Started Successfully",
              mainButton: TextButton(
                onPressed: () => Get.back(),
                child: Text(
                  'Close',
                  style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
                ),
              ),
              icon: Icon(Icons.notification_add, color: AppColors.white),
              colorText: AppColors.white,
              backgroundColor: Colors.green);
          getCompanyBitListData(selectBit.value);
          Get.back();
        }
      } else {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    });
  }

  void updateVisitCall(String visitEntryID, String visitDetails, String customerID, String managerUserID, String nextFollowupDate) {
    print("Using visitEntryID: $visitEntryID"); // Debug log
    // if (visitEntryID.isEmpty) {
    //   Get.snackbar('Error', 'Visit Entry ID is missing',
    //       colorText: AppColors.white, backgroundColor: Colors.red);
    //   return;
    // }
    String effectiveVisitEntryId = visitEntryID.isNotEmpty
        ? visitEntryID
        : (GetStorage().read("EndVisitID") ?? visit_entry_id.value);

    if (effectiveVisitEntryId.isEmpty) {
      Get.snackbar('Error', 'Visit Entry ID is missing',
          colorText: AppColors.white, backgroundColor: Colors.red);
      return;
    }
    isLoading(true);
    updateVisitObs = APICall().updateVisitResponse(effectiveVisitEntryId, visitDetails, customerID, managerUserID, nextFollowupDate);
    updateVisitObs.then((value) {
      updateVisitModel.clear();
      updateVisitModel.add(value);
      isLoading(false);
      update();
      if (value.status == 200) {
        timerController.resetTimer();
        Get.snackbar(
          'Alert',
          "Visit Ended Successfully",
          mainButton: TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Close',
              style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
            ),
          ),
          icon: Icon(Icons.notification_add, color: AppColors.black),
          colorText: AppColors.white,
          backgroundColor: Colors.green,
          duration: Duration(seconds: 3), // Ensure snackbar stays visible
        );
        markVisitEnded(customerID);
        visit_entry_id.value = '';
        saveVisitStates();
        getCompanyBitListData(selectBit.value);
        // Navigator.of(Get.overlayContext!).pop();
        // Navigator.of(Get.context!).canPop();
      } else {
        Get.snackbar(
          'Alert',
          value.message?.toString() ?? "Failed to end visit",
          mainButton: TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Close',
              style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
            ),
          ),
          icon: Icon(Icons.notification_add, color: AppColors.white),
          colorText: AppColors.white,
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        );
      }
    }).catchError((error) {
      isLoading(false);
      update();
      print("Error in updateVisitCall: $error"); // Debug log
      Get.snackbar(
        'Error',
        'An error occurred while ending the visit: $error',
        colorText: AppColors.white,
        backgroundColor: Colors.red,
        duration: Duration(seconds: 3),
      );
    });
  }


  getVisitTypeListData() async {
    isLoading2(true);
    visitTypeObs = APICall().visitTypeListResponse();
    visitTypeObs.then((value) {
      visitTypeModel.clear();
      if (value.data != null) {
        visitTypeModel.addAll(value.data!.map((data) => VisitTypeModel(data: [data])));
      }
      isLoading2(false);
      update();
    });
  }

  getManagerAlongPersonListData() async {
    isLoading3(true);
    managerAlongPersonObs = APICall().managerAlongPersonResponse();
    managerAlongPersonObs.then((value) {
      managerAlongPersonModel.clear();
      if (value.data != null) {
        managerAlongPersonModel.addAll(
            value.data!.map((data) => ManagerAlongPersonModel(data: [data])));
      }
      isLoading3(false);
      update();
    });
  }

  searchVisitData(String? fromDate, String? toDate, String customerID) async {
    isLoading(true);
    searchVisitModel.clear();
    searchVisitObs = APICall().searchVisitsResponse(fromDate, toDate, customerID);
    searchVisitObs.then((value) {
      if (value.data != null) {
        searchVisitModel.addAll(value.data!.map((data) => SearchVisitModel(data: [data])));
      }
      isLoading(false);
      update();
    });
  }

  getVisitMonthListData(String? month, String? year, String type) async {
    isLoading(true);
    getVisitMonthModel.clear();
    getVisitMonthObs = APICall().visitMonthListResponse(month, year, type);
    getVisitMonthObs.then((value) {
      if (value.data != null) {
        getVisitMonthModel.addAll(value.data!.map((data) => GetVisitListModel(data: [data])));
      }
      isLoading(false);
      update();
    });
  }

  void setCustomerID(String customerID) {
    selectCustomerID.value = customerID;
    GetStorage().write('CustomerID', selectCustomerID.value);
    print("CustomerID + ${selectCustomerID.value}");
  }

  void setSelectedVisitID(String visitTypeID) {
    selectVisitTypeID.value = visitTypeID;
    GetStorage().write('VisitTypeID', selectVisitTypeID.value);
  }

  void setSelectManagerUserID(String managerUserID) {
    selectManagerUserID.value = managerUserID;
    GetStorage().write('ManagerUserID', selectManagerUserID.value);
  }


  getBitListData() async {
    isLoading4(true);
    getBitObs = APICall().getBitResponse();
    getBitObs.then((value) {
      getBitModel.clear();
      if (value.data != null) {
        getBitModel.addAll(value.data!.map((data) => GetBitModel(data: [data])));
      }
      isLoading4(false);
      update();
    });
  }

  getCompanyBitListData(String bit) async {
    isLoading5(true);
    getCompanyByBitListObs = APICall().getCompanyByBitResponse(bit);
    getCompanyByBitListObs.then((value) {
      getCompanyByBitListModel.clear();
      if (value.data != null) {
        getCompanyByBitListModel.addAll(
            value.data!.map((data) => GetCompanyByBitListModel(data: [data])));
      }
      isLoading5(false);
      update();
    });
  }
  void onLogout() {
    // Validate active visit before saving
    if (activeVisitCompanyId.value.isNotEmpty) {
      final companyId = activeVisitCompanyId.value;
      if (!visitStatus.containsKey(companyId) || visitStatus[companyId] != true ||
          visitEndedStatus[companyId] == true || visit_entry_id.value.isEmpty) {
        resetAllVisitStates();
      } else {
        saveVisitStates();
      }
    } else {
      saveVisitStates();
    }
  }
}