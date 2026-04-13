// import 'package:amrutalay/ui/followupTreatment/treatment_FollowUpList.dart';
// import 'package:amrutalay/ui/treatment/add_Treatment.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get_storage/get_storage.dart';
//
// import '../../common/app_colors.dart';
// import '../../common/app_font_size.dart';
// import '../../common/display_loader.dart';
// import '../../controller/treatment_Controller.dart';
// import '../dashboard/dashbaord_screen.dart';
//
// class treatmentListScreen extends StatefulWidget {
//   String? from;
//   treatmentListScreen({super.key, this.from});
//
//   @override
//   State<treatmentListScreen> createState() => _treatmentListScreenState();
// }
//
// class _treatmentListScreenState extends State<treatmentListScreen> {
//   TreatmentController treatmentController = Get.put(TreatmentController());
//   @override
//   void initState() {
//     if (widget.from == "treatment_Today_follow") {
//       GetStorage().write("treatmentTodayDate", true);
//     } else {
//       GetStorage().write("treatmentTodayDate", false);
//     }
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//
//       treatmentController.getAllPatientTreatmentCall("","");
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
//               "Treatment List",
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
//                       if (treatmentController.isLoading6.value) {
//                         return displayLoader();
//                       } else {
//                         if (treatmentController.getAllPatientTreatmentList.isEmpty) {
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
//                               treatmentController.getAllPatientTreatmentList.length,
//                               padding: EdgeInsets.only(
//                                   bottom: MediaQuery.sizeOf(context).width / 5),
//                               itemBuilder: (context, index) {
//                                 final treatmentList =
//                                 treatmentController.getAllPatientTreatmentList[index];
//
//                                 return Column(
//                                   children:
//                                   treatmentList.data!.map((treatment) {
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
//                                                     "UniquePatient : ${treatment.uniquePatientId ?? ''}",
//                                                     style:  TextStyle(
//                                                       color: AppColors.black,
//                                                       fontWeight: FontWeight.bold,
//                                                       fontSize: 16,
//                                                       fontFamily: 'roboto',
//                                                     ),
//                                                   ),
//                                                   Text(
//                                                     "Patient : ${treatment.patientName ?? ''}",
//                                                     style:  TextStyle(
//                                                       color: AppColors.black,
//                                                       fontWeight: FontWeight.bold,
//                                                       fontSize: 16,
//                                                       fontFamily: 'roboto',
//                                                     ),
//                                                   ),
//                                                   Divider(height: Get.width/17),
//                                                   Row(
//                                                     children: [
//                                                       Text(
//                                                         'VisitDate: ${treatment.visitDate ?? ''}',
//                                                         style: TextStyle(
//                                                           color: AppColors.black,
//                                                           fontWeight: FontWeight.w600,
//                                                           fontSize: Get.width * 0.04,
//                                                           fontFamily: 'roboto',
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   Text(
//                                                     'MobileNo: ${treatment.mobileNo ?? ''}',
//                                                     style: TextStyle(
//                                                       color: AppColors.black,
//                                                       fontWeight: FontWeight.w600,
//                                                       fontSize: Get.width * 0.04,
//                                                       fontFamily: 'roboto',
//                                                     ),
//                                                   ),
//                                                   Text(
//                                                     'Email: ${treatment.email ?? ''}',
//                                                     style: TextStyle(
//                                                       color: AppColors.black,
//                                                       fontWeight: FontWeight.w600,
//                                                       fontSize: Get.width * 0.04,
//                                                       fontFamily: 'roboto',
//                                                     ),
//                                                   ),
//
//                                                Divider(),
//                                                   Row(
//                                                     mainAxisAlignment: MainAxisAlignment.end,
//                                                     children: [
//                                                       ElevatedButton(
//                                                           onPressed:() {
//                                                             GetStorage().write("TreatID", treatment.treatID.toString());
//                                                             Get.to(TreatmentFollowuplist(
//                                                               treatID: treatment.treatID.toString(),
//                                                               // leadFollowupID: lead.leadFollowupID.toString(),
//                                                             ));
//                                                           }
//                                                           , child: Text("FollowUp")),
//                                                       Tooltip(
//                                                         message: 'Edit Patient ',
//                                                         child: IconButton(
//                                                           onPressed: () {
//                                                             // quotationController.getQuotationTermsAndConditionCall("", "");
//                                                             // quotationController.getTermsAndConditionsCall(quotation.termsAndCondID ?? '');
//                                                             Get.to(() =>add_Treatment_Screen(
//                                                               treatID: treatment.treatID.toString(),
//                                                               uniquePatientId: treatment.uniquePatientId.toString(),
//                                                               patientName: treatment.patientName.toString(),
//                                                               mobileNo: treatment.mobileNo.toString(),
//                                                               visitDate: treatment.visitDate.toString(),
//                                                               dateofBirth: treatment.dateofBirth.toString(),
//                                                               email: treatment.email.toString(),
//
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
//                                                               'Are you sure you want to delete Patient  ${treatment.patientName}?',
//                                                               middleTextStyle:  TextStyle(
//                                                                 fontFamily: 'roboto',
//                                                                 fontSize: Get.width/22,
//                                                               ),
//                                                               backgroundColor: Colors.white,
//                                                               radius: Get.width*0.1,
//                                                               actions: [
//                                                                 TextButton(
//                                                                   onPressed: () {
//                                                                     treatmentController.deletePatientTreatmentCAll(
//                                                                         treatment.treatID.toString());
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
//               Get.to(add_Treatment_Screen(
//                 from: "Add",
//               ));
//             },
//           ),
//
//         ),
//       ),
//     );
//   }
//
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
//             treatmentController.getAllPatientTreatmentCall(value,"");
//           },
//         ),
//       ),
//     );
//   }
// }
import 'package:amrutalay/ui/followupTreatment/treatment_FollowUpList.dart';
import 'package:amrutalay/ui/treatment/add_Treatment.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../controller/treatment_Controller.dart';
import '../dashboard/dashbaord_screen.dart';

class treatmentListScreen extends StatefulWidget {
  String? from;
  treatmentListScreen({super.key, this.from});

  @override
  State<treatmentListScreen> createState() => _treatmentListScreenState();
}

class _treatmentListScreenState extends State<treatmentListScreen> {
  TreatmentController treatmentController = Get.put(TreatmentController());


  @override
  void initState() {
    if (widget.from == "treatment_Today_follow") {
      GetStorage().write("treatmentTodayDate", true);
    } else {
      GetStorage().write("treatmentTodayDate", false);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      treatmentController.getAllPatientTreatmentCall("", "");
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
      child: WillPopScope(
        onWillPop: () async {
          Get.offAll(DashBoardScreen());
          return false;
        },
        child: Scaffold(
          backgroundColor: AppColors.grey1,
          resizeToAvoidBottomInset: false,

          // Beautiful Curved AppBar
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: AppColors.appColor,
            elevation: 0,
            flexibleSpace: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
                gradient: LinearGradient(
                  colors: [AppColors.appColor, AppColors.appColor.withOpacity(0.9)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            title: Text(
              "Patient Treatment List",
              style: TextStyle(
                fontFamily: "roboto",
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 22,
                letterSpacing: 0.5,
              ),
            ),
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios, color: Colors.white),
              onPressed: () => Get.to(DashBoardScreen()),
            ),
          ),

          body: Column(
            children: [
              SizedBox(height: 16),
              _buildSearchBar(),
              SizedBox(height: 12),

              Expanded(
                child: Obx(() {
                  if (treatmentController.isLoading6.value) {
                    return displayLoader();
                  }

                  if (treatmentController.getAllPatientTreatmentList.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.healing_outlined, size: 90, color: Colors.grey[400]),
                          SizedBox(height: 20),
                          Text(
                            "No Treatment Records Found",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey[600],
                              fontFamily: "roboto",
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "Start by adding a new patient",
                            style: TextStyle(color: Colors.grey[500]),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    itemCount: treatmentController.getAllPatientTreatmentList.length,
                    itemBuilder: (context, index) {
                      final treatmentList = treatmentController.getAllPatientTreatmentList[index];

                      return Column(
                        children: treatmentList.data!.map((treatment) {
                          return Container(
                            margin: EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              gradient: LinearGradient(
                                colors: [Colors.white, Color(0xFFF8FFFE)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.appColor.withOpacity(0.15),
                                  blurRadius: 15,
                                  offset: Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Card(
                              elevation: 2,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                              margin: EdgeInsets.zero,
                              child: Padding(
                                padding: EdgeInsets.all(Get.width/20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Patient Header with Avatar
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          radius: Get.width/14,
                                          backgroundColor: AppColors.appColor.withOpacity(0.15),
                                          child: Text(
                                            (treatment.patientName?.substring(0, 1).toUpperCase() ?? "P"),
                                            style: TextStyle(
                                              color: AppColors.appColor,
                                              fontSize: Get.width/14,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: Get.width/22),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                treatment.patientName ?? "",
                                                style: TextStyle(
                                                  fontSize: Get.width/18,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.black,
                                                  fontFamily: "roboto",
                                                ),
                                              ),
                                              Text(
                                                "ID: ${treatment.uniquePatientId ?? ''}",
                                                style: TextStyle(
                                                  fontSize: Get.width/25,
                                                  color: Colors.grey[600],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: Get.width/22, vertical: Get.width/44),
                                          decoration: BoxDecoration(
                                            color: AppColors.appColor.withOpacity(0.15),
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Text(
                                            treatment.visitDate ?? "",
                                            style: TextStyle(
                                              color: AppColors.appColor,
                                              fontWeight: FontWeight.bold,
                                              fontSize: Get.width/25,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    SizedBox(height: Get.width/22),
                                    Divider(color: Colors.grey[300]),

                                    // Details
                                    _infoTile(Icons.phone, "Mobile", treatment.mobileNo ?? ""),
                                    _infoTile(Icons.email, "Email", treatment.email ?? ""),

                                    SizedBox(height: Get.width/22),

                                    // Action Buttons
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        ElevatedButton.icon(
                                          onPressed: () {
                                            GetStorage().write("TreatID", treatment.treatID.toString());
                                            Get.to(TreatmentFollowuplist(
                                              treatID: treatment.treatID.toString(),
                                            ));
                                          },
                                          icon: Icon(Icons.history, size: Get.width/18),
                                          label: Text("Follow Up"),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.blue.shade600,
                                            foregroundColor: Colors.white,
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                            padding: EdgeInsets.symmetric(horizontal: Get.width/44, vertical: Get.width/44),
                                          ),
                                        ),

                                        SizedBox(width: Get.width/33),

                                        _actionIcon(
                                          icon: Icons.edit_note,
                                          color: Colors.orange,
                                          tooltip: "Edit Patient Treatment",
                                          onTap: () {
                                            Get.to(() => add_Treatment_Screen(
                                              treatID: treatment.treatID.toString(),
                                              uniquePatientId: treatment.uniquePatientId.toString(),
                                              patientName: treatment.patientName.toString(),
                                              mobileNo: treatment.mobileNo.toString(),
                                              visitDate: treatment.visitDate.toString(),
                                              dateofBirth: treatment.dateofBirth.toString(),
                                              email: treatment.email.toString(),
                                              from: "Edit",
                                            ));
                                          },
                                        ),

                                        SizedBox(width: Get.width/22),

                                        _actionIcon(
                                          icon: Icons.delete_outline,
                                          color: Colors.red,
                                          tooltip: "Delete Patient Treatment",
                                          onTap: () {
                                            Get.defaultDialog(
                                              title: "Delete Patient Treatment",
                                              titleStyle: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
                                              middleText: "Are you sure you want to delete\n${treatment.patientName}?",
                                              backgroundColor: Colors.white,
                                              radius: 20,
                                              confirm: TextButton(
                                                style: TextButton.styleFrom(backgroundColor: Colors.red),
                                                onPressed: () {
                                                  treatmentController.deletePatientTreatmentCAll(treatment.treatID.toString());
                                                  Get.back();
                                                },
                                                child: Text("Delete", style: TextStyle(color: Colors.white)),
                                              ),
                                              cancel: TextButton(
                                                onPressed: () => Get.back(),
                                                child: Text("Cancel"),
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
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

          // Beautiful Floating Action Button
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {
              Get.to(add_Treatment_Screen(from: "Add"));
            },
            backgroundColor: AppColors.appColor,
            elevation: 10,
            icon: Icon(Icons.add, color: Colors.white),
            label: Text(
              "Add New Patient",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        ),
      ),
    );
  }

  Widget _infoTile(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Get.width/66),
      child: Row(
        children: [
          Icon(icon, size: Get.width/20, color: AppColors.appColor),
          SizedBox(width: Get.width/40),
          Text(
            "$label: ",
            style: TextStyle(fontWeight: FontWeight.w600, color: Colors.grey[700]),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(color: AppColors.black, fontSize: Get.width/25),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionIcon({required IconData icon, required Color color, required String tooltip, required VoidCallback onTap}) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        borderRadius: BorderRadius.circular(Get.width/22),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(Get.width/44),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(Get.width/33),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Icon(icon, color: color, size: Get.width/14),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Get.width/22),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(Get.width/22),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4)),
          ],
        ),
        child: TextField(
          onChanged: (value) {
            treatmentController.getAllPatientTreatmentCall(value, "");
          },
          decoration: InputDecoration(
            hintText: "Search patient...",
            hintStyle: TextStyle(color: Colors.grey[600], fontSize: 16),
            prefixIcon: Icon(Icons.search, color: AppColors.appColor, size: 26),
            // suffixIcon: IconButton(
            //   icon: Icon(Icons.clear, color: Colors.grey),
            //   onPressed: () {
            //     // Clear search
            //
            //   },
            // ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          ),
        ),
      ),
    );
  }
}