// import 'package:amrutalay/common/display_loader.dart';
// import 'package:amrutalay/controller/patient_Controller.dart';
// import 'package:amrutalay/ui/patient/add_patient.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
//
// import '../../common/app_colors.dart';
// import '../../common/app_font_size.dart';
// import '../dashboard/dashbaord_screen.dart';
//
// class patientListScreen extends StatefulWidget {
//   const patientListScreen({super.key});
//
//   @override
//   State<patientListScreen> createState() => _patientListScreenState();
// }
//
// class _patientListScreenState extends State<patientListScreen> {
//  PatientController patientController = Get.put(PatientController());
//   @override
//   void initState() {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//    patientController.getAllPatientCall("");
//     },);
//     // TODO: implement initState
//     super.initState();
//
//   }
//   @override
//   Widget build(BuildContext context) {
//     return MediaQuery(
//       data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
//       child: WillPopScope(
//         onWillPop: () async {
//           Get.offAll(DashBoardScreen());
//
//           return false;
//         },
//         child: Scaffold(
//           backgroundColor: AppColors.grey1,
//           resizeToAvoidBottomInset: false,
//           appBar: AppBar(
//             centerTitle: true,
//             iconTheme: IconThemeData(color: Colors.white),
//             backgroundColor: AppColors.appColor,
//             shadowColor: Colors.transparent,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.vertical(
//                 bottom: Radius.circular(30),
//               ),
//             ),
//             title: Text(
//               "Patient List",
//               style: TextStyle(
//                   fontFamily: "roboto",
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.white,
//                   fontSize: Get.width / AppFontsSize.appHeaderTextSize),
//             ),
//             leading: IconButton(onPressed: () {
//               Get.to(DashBoardScreen());
//             }, icon: Icon(Icons.arrow_back_ios)),
//
//
//           ),
//
//           body: Stack(
//             children: [
//               Column(
//                 children: [
//                   _buildSearchBar(),
//                   Expanded(
//                     child: Obx(() {
//                       if (patientController.isLoading6.value) {
//                         return displayLoader();
//                       } else {
//                         if (patientController.getAllPatientList.isEmpty) {
//                           return Center(
//                               child: Text(
//                                   'No Disease data found ',
//                                   textAlign: TextAlign.center,
//                                   style: TextStyle(
//                                     color: AppColors.black,
//                                     fontSize: Get.width /
//                                         AppFontsSize.appRegularTextSize,
//                                     fontFamily: "roboto",
//                                   )));
//                         } else {
//                           return Scrollbar(
//                             thickness: 8,
//                             thumbVisibility: true,
//                             interactive: true,
//                             trackVisibility: true,
//                             radius: Radius.circular(10),
//                             child: ListView.builder(
//                               itemCount:
//                               patientController.getAllPatientList.length,
//                               padding: EdgeInsets.only(
//                                   bottom: MediaQuery.sizeOf(context).width / 5),
//                               itemBuilder: (context, index) {
//                                 final patientList =
//                                 patientController.getAllPatientList[index];
//
//                                 return Column(
//                                   children:
//                                   patientList.data!.map((patient) {
//                                     return Card(
//                                       margin: EdgeInsets.symmetric(
//                                         horizontal: Get.width * 0.03,
//                                         vertical: Get.width * 0.015,
//                                       ),
//                                       color: Colors.white,
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(Get.width * 0.04),
//                                       ),
//                                       elevation: 3,
//                                       child: Padding(
//                                         padding: EdgeInsets.all(Get.width * 0.04),
//                                         child: Row(
//                                           children: [
//                                             Expanded(
//                                               child: Column(
//                                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                                 children: [
//                                                   Text(
//                                                     "UniquePatient : ${patient.uniquePatientId ?? ''}",
//                                                     style:  TextStyle(
//                                                       color: AppColors.black,
//                                                       fontWeight: FontWeight.bold,
//                                                       fontSize: 16,
//                                                       fontFamily: 'roboto',
//                                                     ),
//                                                   ),
//                                                   Divider(height: Get.width/17),
//                                                   Text(
//                                                     "Patient : ${patient.patientName ?? ''}",
//                                                     style:  TextStyle(
//                                                       color: AppColors.black,
//                                                       fontWeight: FontWeight.bold,
//                                                       fontSize: 16,
//                                                       fontFamily: 'roboto',
//                                                     ),
//                                                   ),
//                                                   SizedBox(height: Get.width/66),
//                                                   Text(
//                                                     "Mobile No : ${patient.mobileNo ?? ''}",
//                                                     style:  TextStyle(
//                                                       color: AppColors.black,
//                                                       fontWeight: FontWeight.bold,
//                                                       fontSize: 16,
//                                                       fontFamily: 'roboto',
//                                                     ),
//                                                   ),
//                                                   SizedBox(height: Get.width/66),
//                                                   Text(
//                                                     'Email: ${patient.email ?? ''}',
//                                                     style: TextStyle(
//                                                       color: AppColors.black,
//                                                       fontWeight: FontWeight.w600,
//                                                       fontSize: Get.width * 0.04,
//                                                       fontFamily: 'roboto',
//                                                     ),
//                                                   ),
//                                                   SizedBox(height: Get.width/66),
//                                                   buildStatus(patient.gender.toString()),
//                                                   // Text(
//                                                   //   'Gender: ${patient.gender ?? ''}',
//                                                   //   style: TextStyle(
//                                                   //     color: AppColors.black,
//                                                   //     fontWeight: FontWeight.w600,
//                                                   //     fontSize: Get.width * 0.04,
//                                                   //     fontFamily: 'roboto',
//                                                   //   ),
//                                                   // ),
//                                                   SizedBox(height: Get.width/66),
//                                                   Row(
//                                                     mainAxisAlignment: MainAxisAlignment.end,
//                                                     children: [
//                                                       Tooltip(
//                                                         message: 'Edit Patient ',
//                                                         child: IconButton(
//                                                           onPressed: () {
//                                                             // quotationController.getQuotationTermsAndConditionCall("", "");
//                                                             // quotationController.getTermsAndConditionsCall(quotation.termsAndCondID ?? '');
//                                                             Get.to(() =>addPatientScreen(
//                                                               patientId: patient.patientID.toString(),
//                                                               patientName: patient.patientName.toString(),
//                                                               mobileNo: patient.mobileNo.toString(),
//                                                               cityID: patient.cityID.toString(),
//                                                               stateID: patient.stateID.toString(),
//                                                               gender: patient.gender.toString(),
//                                                               email: patient.email.toString(),
//                                                               from: "Edit",
//                                                             ));
//                                                           },
//                                                           icon: Container(
//                                                             padding:  EdgeInsets.all(8),
//                                                             decoration: BoxDecoration(
//                                                               color: AppColors.appColor,
//                                                               borderRadius: BorderRadius.circular(8),
//                                                             ),
//                                                             child:  Icon(
//                                                               Icons.edit_note_outlined,
//                                                               color: AppColors.white,
//                                                               size: Get.width/18,
//                                                             ),
//                                                           ),
//                                                         ),
//                                                       ),
//                                                       SizedBox(height: Get.width/44),
//
//                                                       Tooltip(
//                                                         message: 'Delete Patient ',
//                                                         child: IconButton(
//                                                           onPressed: () {
//                                                             Get.defaultDialog(
//                                                               title: 'Delete Patient ',
//                                                               titleStyle:  TextStyle(
//                                                                 fontFamily: 'roboto',
//                                                                 fontWeight: FontWeight.bold,
//                                                                 color: AppColors.black,
//                                                               ),
//                                                               middleText:
//                                                               'Are you sure you want to delete Patient  ${patient.patientName}?',
//                                                               middleTextStyle:  TextStyle(
//                                                                 fontFamily: 'roboto',
//                                                                 fontSize: Get.width/22,
//                                                               ),
//                                                               backgroundColor: Colors.white,
//                                                               radius: Get.width*0.1,
//                                                               actions: [
//                                                                 TextButton(
//                                                                   onPressed: () {
//                                                                     patientController.deletePatientCAll(
//                                                                         patient.patientID.toString());
//                                                                     Get.back();
//                                                                   },
//                                                                   child: Container(
//                                                                     padding: EdgeInsets.symmetric(
//                                                                       horizontal: Get.width * 0.05,
//                                                                       vertical: Get.width * 0.025,
//                                                                     ),
//                                                                     decoration: BoxDecoration(
//                                                                       color: AppColors.appColor,
//                                                                       borderRadius: BorderRadius.circular(8),
//                                                                     ),
//                                                                     child:  Text(
//                                                                       'Yes',
//                                                                       style: TextStyle(
//                                                                         color: AppColors.white,
//                                                                         fontFamily: 'roboto',
//                                                                         fontSize: Get.width/26,
//                                                                       ),
//                                                                     ),
//                                                                   ),
//                                                                 ),
//
//                                                                 TextButton(
//                                                                   onPressed: () => Get.back(),
//                                                                   child: Container(
//                                                                     padding: EdgeInsets.symmetric(
//                                                                       horizontal: Get.width * 0.05,
//                                                                       vertical: Get.width * 0.025,
//                                                                     ),
//                                                                     decoration: BoxDecoration(
//                                                                       color: AppColors.grey,
//                                                                       borderRadius: BorderRadius.circular(8),
//                                                                     ),
//                                                                     child:  Text(
//                                                                       'No',
//                                                                       style: TextStyle(
//                                                                         color: AppColors.white,
//                                                                         fontFamily: 'roboto',
//                                                                         fontSize: Get.width/26,
//                                                                       ),
//                                                                     ),
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             );
//                                                           },
//                                                           icon: Container(
//                                                             padding:  EdgeInsets.all(8),
//                                                             decoration: BoxDecoration(
//                                                               color: Colors.red ,
//                                                               borderRadius: BorderRadius.circular(8),
//                                                             ),
//                                                             child:  Icon(
//                                                               Icons.delete_outline,
//                                                               color: AppColors.white,
//                                                               size: Get.width/18,
//                                                             ),
//                                                           ),
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//
//                                           ],
//                                         ),
//                                       ),
//                                     );
//                                   }).toList(),
//                                 );
//                               },
//                             ),
//                           );
//                         }
//                       }
//                     }),
//                   )
//                 ],
//               ),
//             ],
//           ),
//           floatingActionButton: FloatingActionButton(
//             child: Icon(
//               Icons.add,
//               color: AppColors.white,
//             ),
//             backgroundColor: AppColors.appColor,
//             onPressed: () {
//               Get.to(addPatientScreen(
//                 from: "Add",
//               ));
//             },
//           ),
//
//         ),
//       ),
//     );
//   }
//  Widget buildStatus(String? status) {
//    String text = "";
//    Color color = Colors.black;
//
//    switch (status) {
//      case "1":
//        text = "Male";
//        color = Colors.blue;
//        break;
//
//      case "2":
//        text = "Female";
//        color = Colors.green;
//        break;
//
//      case "3":
//        text = "Other";
//        color = Colors.red;
//        break;
//      default:
//        text = "";
//        color = Colors.grey;
//    }
//
//    return Row(
//      children: [
//        Text(
//          "Gender :",
//          style: TextStyle(
//            fontSize: 16,
//            fontWeight: FontWeight.w600,
//            color: color,
//          ),
//        ),
//        Text(
//          " $text ",
//          style: TextStyle(
//            fontSize: 16,
//            fontWeight: FontWeight.w600,
//            color: color,
//          ),
//        ),
//      ],
//    );
//  }
//   Widget _buildSearchBar() {
//     return Padding(
//       padding: EdgeInsets.symmetric(
//         horizontal: Get.width * 0.04,
//         vertical: Get.height * 0.015,
//       ),
//       child: AnimatedContainer(
//         duration:  Duration(milliseconds: 300),
//         decoration: BoxDecoration(
//           color: AppColors.white,
//           borderRadius: BorderRadius.circular(12),
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.grey.withOpacity(0.2),
//               blurRadius: 6,
//               offset:  Offset(0, 2),
//             ),
//           ],
//         ),
//         child: TextField(
//           decoration: InputDecoration(
//             hintText: "Search...",
//             hintStyle: TextStyle(
//               fontFamily: "roboto",
//               color: AppColors.grey.withOpacity(0.6),
//               fontSize: Get.width / 24,
//             ),
//             prefixIcon: Icon(
//               Icons.search,
//               color: AppColors.grey.withOpacity(0.6),
//               size: Get.width / 18,
//             ),
//             border: InputBorder.none,
//             contentPadding: EdgeInsets.symmetric(
//               horizontal: Get.width * 0.04,
//               vertical: Get.height * 0.015,
//             ),
//           ),
//           style: TextStyle(
//             fontFamily: "roboto",
//             color: AppColors.black,
//             fontSize: Get.width / 24,
//           ),
//           onChanged: (value) {
//             //  _privatePartyController.getPrivateCustomerListCall("1", value);
//             patientController.getAllPatientCall(value);
//           },
//         ),
//       ),
//     );
//   }
// }
import 'package:amrutalay/common/display_loader.dart';
import 'package:amrutalay/controller/patient_Controller.dart';
import 'package:amrutalay/ui/patient/add_patient.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../dashboard/dashbaord_screen.dart';

class patientListScreen extends StatefulWidget {
  const patientListScreen({super.key});

  @override
  State<patientListScreen> createState() => _patientListScreenState();
}

class _patientListScreenState extends State<patientListScreen> {
  final PatientController patientController = Get.put(PatientController());

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      patientController.getAllPatientCall("");
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
      child: WillPopScope(
        onWillPop: () async {
          Get.offAll(() => DashBoardScreen());
          return false;
        },
        child: Scaffold(
          backgroundColor: AppColors.grey1,
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: AppColors.appColor,
            elevation: 0,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            title: const Text(
              "Patient List",
              style: TextStyle(
                fontFamily: "roboto",
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 22,
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
              onPressed: () => Get.to(() => DashBoardScreen()),
            ),
          ),
          body: Column(
            children: [
              const SizedBox(height: 16),
              _buildSearchBar(),
              const SizedBox(height: 8),
              Expanded(
                child: Obx(() {
                  if (patientController.isLoading6.value) {
                    return displayLoader();
                  }

                  if (patientController.getAllPatientList.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.people_outline, size: 80, color: Colors.grey[400]),
                          const SizedBox(height: 16),
                          Text(
                            'No Patient Found',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey[600],
                              fontFamily: "roboto",
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: Get.width * 0.04, vertical: 8),
                    itemCount: patientController.getAllPatientList.length,
                    itemBuilder: (context, index) {
                      final patientList = patientController.getAllPatientList[index];
                      return Column(
                        children: patientList.data!.map((patient) {
                          return Container(
                            margin:  EdgeInsets.only(bottom: Get.width/20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(Get.width/12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: Get.width/44,
                                  offset:  Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding:  EdgeInsets.all(Get.width/18),
                              child: Row(
                                children: [
                                  // Avatar Circle
                                  // CircleAvatar(
                                  //   radius: Get.width/22,
                                  //   backgroundColor: AppColors.appColor.withOpacity(0.15),
                                  //   child: Text(
                                  //     patient.patientName?.substring(0, 1).toUpperCase() ?? "P",
                                  //     style: TextStyle(
                                  //       fontSize: Get.width/12,
                                  //       fontWeight: FontWeight.bold,
                                  //       color: AppColors.appColor,
                                  //     ),
                                  //   ),
                                  // ),
                                  //  SizedBox(width: Get.width/44),

                                  // Patient Details
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          patient.patientName ?? "",
                                          style:  TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: "roboto",
                                            color: AppColors.black,
                                          ),
                                        ),
                                         SizedBox(height: Get.width/55),
                                        Text(
                                          "ID: ${patient.uniquePatientId ?? ''}",
                                          style: TextStyle(
                                            fontSize: Get.width/25,
                                            color: Colors.grey[700],
                                          ),
                                        ),
                                         SizedBox(height: 8),
                                        Row(
                                          children: [
                                            Icon(Icons.phone, size: Get.width/25, color: Colors.grey[600]),
                                            SizedBox(width: Get.width/44),
                                            Text(
                                              patient.mobileNo ?? "",
                                              style: TextStyle(color: Colors.grey[700]),
                                            ),
                                          ],
                                        ),
                                         SizedBox(height: Get.width/55),
                                        Row(
                                          children: [
                                            Icon(Icons.email_outlined, size: Get.width/20, color: Colors.grey[600]),
                                             SizedBox(width: Get.width/44),
                                            Expanded(
                                              child: Text(
                                                patient.email ?? "",
                                                style: TextStyle(color: Colors.grey[700]),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                         SizedBox(height: Get.width/44),
                                        buildGenderBadge(patient.gender.toString()),
                                      ],
                                    ),
                                  ),

                                  // Action Buttons
                                  Column(
                                    children: [
                                      IconButton(
                                        tooltip: "Edit Patient",
                                        icon: Container(
                                          padding:  EdgeInsets.all(Get.width/44),
                                          decoration: BoxDecoration(
                                            color: AppColors.appColor,
                                            shape: BoxShape.circle,
                                            boxShadow: [
                                              BoxShadow(
                                                color: AppColors.appColor.withOpacity(0.3),
                                                blurRadius: Get.width/44,
                                                offset:  Offset(0, 4),
                                              )
                                            ],
                                          ),
                                          child:  Icon(Icons.edit_outlined, color: Colors.white, size: Get.width/18),
                                        ),
                                        onPressed: () {
                                          Get.to(() => addPatientScreen(
                                            patientId: patient.patientID.toString(),
                                            patientName: patient.patientName.toString(),
                                            mobileNo: patient.mobileNo.toString(),
                                            cityID: patient.cityID.toString(),
                                            stateID: patient.stateID.toString(),
                                            gender: patient.gender.toString(),
                                            email: patient.email.toString(),
                                            from: "Edit",
                                          ));
                                        },
                                      ),
                                       SizedBox(height: Get.width/44),
                                      IconButton(
                                        tooltip: "Delete Patient",
                                        icon: Container(
                                          padding:  EdgeInsets.all(Get.width/44),
                                          decoration: BoxDecoration(
                                            color: Colors.red,
                                            shape: BoxShape.circle,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.red.withOpacity(0.3),
                                                blurRadius: Get.width/44,
                                                offset:  Offset(0, 4),
                                              )
                                            ],
                                          ),
                                          child:  Icon(Icons.delete_outline, color: Colors.white, size: Get.width/18),
                                        ),
                                        onPressed: () {
                                          Get.defaultDialog(
                                            title: "Delete Patient",
                                            titleStyle:  TextStyle(fontWeight: FontWeight.bold),
                                            middleText: "Are you sure you want to delete\n${patient.patientName}?",
                                            middleTextStyle:  TextStyle(fontSize: Get.width/22),
                                            backgroundColor: Colors.white,
                                            radius: Get.width/22,
                                            actions: [
                                              TextButton(
                                                onPressed: () => Get.back(),
                                                child:  Text("Cancel", style: TextStyle(color: Colors.grey)),
                                              ),
                                              ElevatedButton(
                                                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                                                onPressed: () {
                                                  patientController.deletePatientCAll(patient.patientID.toString());
                                                  Get.back();
                                                },
                                                child:  Text("Delete", style: TextStyle(color: Colors.white)),
                                              ),
                                            ],
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  );
                }),
              ),
            ],
          ),

          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {
              Get.to(() => addPatientScreen(from: "Add"));
            },
            backgroundColor: AppColors.appColor,
            icon:  Icon(Icons.add, color: Colors.white),
            label:  Text("Add Patient", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            elevation: 10,
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        ),
      ),
    );
  }

  Widget buildGenderBadge(String? genderId) {
    String text = "";
    Color color = Colors.grey;

    switch (genderId) {
      case "1":
        text = "Male";
        color = Colors.blue;
        break;
      case "2":
        text = "Female";
        color = Colors.pink;
        break;
      case "3":
        text = "Other";
        color = Colors.purple;
        break;
    }

    return Container(
      padding:  EdgeInsets.symmetric(horizontal: Get.width/33, vertical: Get.width/44),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(Get.width/20),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: Get.width/28,
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Get.width * 0.05),
      child: Container(
        height: Get.width/6.5,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: Get.width/44,
              offset:  Offset(0, 6),
            ),
          ],
        ),
        child: TextField(
          onChanged: (value) {
            patientController.getAllPatientCall(value);
          },
          decoration: InputDecoration(
            hintText: "Search patient by name or ID...",
            hintStyle: TextStyle(color: Colors.grey[500], fontSize: 16),
            prefixIcon: Icon(Icons.search, color: AppColors.appColor, size: 26),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          ),
        ),
      ),
    );
  }
}