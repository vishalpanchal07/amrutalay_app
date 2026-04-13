// import 'package:amrutalay/controller/lead_Controller.dart';
// import 'package:amrutalay/ui/followupLead/leadFollowUp_ListScreen.dart';
// import 'package:amrutalay/ui/lead/add_LeadScreen.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get_storage/get_storage.dart';
//
// import '../../common/app_colors.dart';
// import '../../common/app_font_size.dart';
// import '../../common/display_loader.dart';
// import '../dashboard/dashbaord_screen.dart';
//
// class leadListScreen extends StatefulWidget {
//   String? from;
//   leadListScreen({super.key, this.from});
//
//   @override
//   State<leadListScreen> createState() => _leadListScreenState();
// }
//
// class _leadListScreenState extends State<leadListScreen> {
//   LeadController leadController = Get.put(LeadController());
//   DateTime? Date;
//
//   DateTime date = DateTime.now();
//   @override
//   void initState() {
//     Date = date ;
//     if (widget.from == "dash") {
//       GetStorage().write("date", true);
//     } else {
//       GetStorage().write("date", false);
//     }
//     if (widget.from == "today_lead_follow") {
//       GetStorage().write("follow_today", true);
//     } else {
//       GetStorage().write("follow_today", false);
//     }
//     if (widget.from == "over_due_lead_follow") {
//       GetStorage().write("overDueDate", true);
//     } else {
//       GetStorage().write("overDueDate", false);
//     }
//
//
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       leadController.getAllLeadCall("", widget.from == "dash" ? "${date}" : "","","");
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
//               "Lead List",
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
//                    _buildSearchBar(),
//                   Expanded(
//                     child: Obx(() {
//                       if (leadController.isLoading6.value) {
//                         return displayLoader();
//                       } else {
//                         if (leadController.getAllLeadList.isEmpty) {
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
//                               leadController.getAllLeadList.length,
//                               padding: EdgeInsets.only(
//                                   bottom: MediaQuery.sizeOf(context).width / 5),
//                               itemBuilder: (context, index) {
//                                 final leadList =
//                                 leadController.getAllLeadList[index];
//
//                                 return Column(
//                                   children:
//                                   leadList.data!.map((lead) {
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
//                                                   Row(
//                                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                                     children: [
//                                                       Text(
//                                                         "Lead No : ${lead.leadNo ?? ''}",
//                                                         style:  TextStyle(
//                                                           color: AppColors.black,
//                                                           fontWeight: FontWeight.bold,
//                                                           fontSize: Get.width * 0.045,
//                                                           fontFamily: 'roboto',
//                                                         ),
//                                                       ),
//                                                       Text(
//                                                         'Lead Date: ${lead.leadDate ?? ''}',
//                                                         style: TextStyle(
//                                                           color: AppColors.black,
//                                                           fontWeight: FontWeight.w600,
//                                                           fontSize: Get.width * 0.045,
//                                                           fontFamily: 'roboto',
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   Text(
//                                                     "Patient Name : ${lead.patientName ?? ''}",
//                                                     style:  TextStyle(
//                                                       color: AppColors.black,
//                                                       fontWeight: FontWeight.bold,
//                                                       fontSize: 16,
//                                                       fontFamily: 'roboto',
//                                                     ),
//                                                   ),
//                                                   Divider(height: Get.width/17),
//                                                   Text("Mobile No : ${lead.mobileNo ?? ''}"),
//
//                                                   SizedBox(height: Get.width/66),
//                                                   Text("Centre Name : ${lead.centreName ?? ''}"),
//                                                   SizedBox(height: Get.width/66),
//                                                   buildStatus(lead.status.toString()),
//                                                   SizedBox(height: Get.width/66),
//                                                   Divider(),
//                                                   Row(
//                                                     mainAxisAlignment: MainAxisAlignment.end,
//                                                     children: [
//                                                       ElevatedButton(
//                                                           onPressed:() {
//                                                             GetStorage().write("LeadID", lead.leadID.toString());
//                                                             Get.to(LeadFollowUpList(
//                                                               leadId: lead.leadID.toString(),
//                                                              // leadFollowupID: lead.leadFollowupID.toString(),
//                                                             ));
//                                                           }
//                                                           , child: Text("FollowUp")),
//                                                       Tooltip(
//                                                         message: 'Edit Lead ',
//                                                         child: IconButton(
//                                                           onPressed: () {
//                                                             // quotationController.getQuotationTermsAndConditionCall("", "");
//                                                             // quotationController.getTermsAndConditionsCall(quotation.termsAndCondID ?? '');
//                                                             Get.to(() =>addLeadScreen(
//                                                               leadNo: lead.leadNo.toString(),
//                                                               leadDate: lead.leadDate.toString(),
//                                                               leadId: lead.leadID.toString(),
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
//                                                         message: 'Delete Lead ',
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
//                                                               'Are you sure you want to delete Patient  ${lead.patientName}?',
//                                                               middleTextStyle:  TextStyle(
//                                                                 fontFamily: 'roboto',
//                                                                 fontSize: Get.width/22,
//                                                               ),
//                                                               backgroundColor: Colors.white,
//                                                               radius: Get.width*0.1,
//                                                               actions: [
//                                                                 TextButton(
//                                                                   onPressed: () {
//                                                                     leadController.deleteLeadCAll(
//                                                                         lead.leadID.toString());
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
//               Get.to(addLeadScreen(
//                 from: "Add",
//               ));
//             },
//           ),
//
//         ),
//       ),
//     );
//   }
//   Widget buildStatus(String? status) {
//     String text = "";
//     Color color = Colors.black;
//
//     switch (status) {
//       case "0":
//         text = "Running";
//         color = Colors.blue;
//         break;
//
//       case "1":
//         text = "Confirm";
//         color = Colors.green;
//         break;
//
//       case "2":
//         text = "Cancel";
//         color = Colors.red;
//         break;
//
//       case "3":
//         text = "Forwarded";
//         color = Colors.blue;
//         break;
//
//       default:
//         text = "Running";
//         color = Colors.grey;
//     }
//
//     return Row(
//       children: [
//         Text(
//           "Status :",
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.w600,
//             color: color,
//           ),
//         ),
//         Text(
//           " $text ",
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.w600,
//             color: color,
//           ),
//         ),
//       ],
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
//             hintText: "Search....",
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
//           leadController.getAllLeadCall(value, widget.from == "dash" ? "${date}" : "","","");
//           },
//         ),
//       ),
//     );
//   }
// }
import 'package:amrutalay/controller/lead_Controller.dart';
import 'package:amrutalay/ui/followupLead/leadFollowUp_ListScreen.dart';
import 'package:amrutalay/ui/lead/add_LeadScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../dashboard/dashbaord_screen.dart';

class leadListScreen extends StatefulWidget {
  String? from;
  leadListScreen({super.key, this.from});

  @override
  State<leadListScreen> createState() => _leadListScreenState();
}

class _leadListScreenState extends State<leadListScreen> {
  LeadController leadController = Get.put(LeadController());
  DateTime? Date;
  DateTime date = DateTime.now();

  @override
  void initState() {
    Date = date;
    if (widget.from == "dash") {
      GetStorage().write("date", true);
    } else {
      GetStorage().write("date", false);
    }
    if (widget.from == "today_lead_follow") {
      GetStorage().write("follow_today", true);
    } else {
      GetStorage().write("follow_today", false);
    }
    if (widget.from == "over_due_lead_follow") {
      GetStorage().write("overDueDate", true);
    } else {
      GetStorage().write("overDueDate", false);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      leadController.getAllLeadCall("", widget.from == "dash" ? "$date" : "", "", "");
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
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: AppColors.appColor,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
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
              "Lead List",
              style: TextStyle(
                fontFamily: "roboto",
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 22,
                letterSpacing: 0.6,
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
                  if (leadController.isLoading6.value) {
                    return displayLoader();
                  }

                  if (leadController.getAllLeadList.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.people_outline, size: 90, color: Colors.grey[400]),
                          SizedBox(height: 20),
                          Text(
                            "No Leads Found",
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.grey[700]),
                          ),
                          SizedBox(height: 8),
                          Text("Try adding a new lead", style: TextStyle(color: Colors.grey[500])),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    itemCount: leadController.getAllLeadList.length,
                    itemBuilder: (context, index) {
                      final leadList = leadController.getAllLeadList[index];

                      return Column(
                        children: leadList.data!.map((lead) {
                          return Container(
                            margin: EdgeInsets.only(bottom: 18),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(26),
                              gradient: LinearGradient(
                                colors: [Colors.white, Color(0xFFF8FFFE)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.appColor.withOpacity(0.18),
                                  blurRadius: 15,
                                  offset: Offset(0, 10),
                                ),
                              ],
                            ),
                            child: Card(
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
                              margin: EdgeInsets.zero,
                              child: Padding(
                                padding: EdgeInsets.all(22),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Header: Lead No & Date
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text: "Lead No: ",
                                                style: TextStyle(color: Colors.grey[700], fontSize: 15),
                                              ),
                                              TextSpan(
                                                text: lead.leadNo.toString(),
                                                style: TextStyle(
                                                  color: AppColors.black,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 17,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                          decoration: BoxDecoration(
                                            color: AppColors.appColor.withOpacity(0.12),
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Text(
                                            lead.leadDate ?? "",
                                            style: TextStyle(
                                              color: AppColors.appColor,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    SizedBox(height: 12),

                                    // Patient Name with Avatar
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 26,
                                          backgroundColor: AppColors.appColor.withOpacity(0.15),
                                          child: Text(
                                            (lead.patientName?.isNotEmpty == true
                                                ? lead.patientName![0].toUpperCase()
                                                : "L"),
                                            style: TextStyle(
                                              color: AppColors.appColor,
                                              fontSize: 22,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 14),
                                        Expanded(
                                          child: Text(
                                            lead.patientName ?? "Unknown Patient",
                                            style: TextStyle(
                                              fontSize: 19,
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.black,
                                              fontFamily: "roboto",
                                            ),
                                          ),
                                        ),
                                        buildStatusChip(lead.status.toString()),
                                      ],
                                    ),

                                    SizedBox(height: 18),

                                    Divider(color: Colors.grey[300]),

                                    // Details
                                    _infoRow(Icons.phone, "Mobile No", lead.mobileNo ?? "N/A"),
                                    _infoRow(Icons.location_on, "Centre", lead.centreName ?? "Not Specified"),

                                    SizedBox(height: 20),

                                    // Action Buttons
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        ElevatedButton.icon(
                                          onPressed: () {
                                            GetStorage().write("LeadID", lead.leadID.toString());
                                            Get.to(LeadFollowUpList(
                                              leadId: lead.leadID.toString(),
                                            ));
                                          },
                                          icon: Icon(Icons.history, size: 18),
                                          label: Text("Follow Up"),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.indigo,
                                            foregroundColor: Colors.white,
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                            padding: EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                                          ),
                                        ),

                                        SizedBox(width: 12),

                                        _actionIcon(
                                          icon: Icons.edit_note_outlined,
                                          color: Colors.orange,
                                          tooltip: "Edit Lead",
                                          onTap: () {
                                            Get.to(() => addLeadScreen(
                                              leadNo: lead.leadNo.toString(),
                                              leadDate: lead.leadDate.toString(),
                                              leadId: lead.leadID.toString(),
                                              from: "Edit",
                                            ));
                                          },
                                        ),

                                        SizedBox(width: 10),

                                        _actionIcon(
                                          icon: Icons.delete_outline,
                                          color: Colors.red,
                                          tooltip: "Delete Lead",
                                          onTap: () {
                                            Get.defaultDialog(
                                              title: "Delete Lead",
                                              titleStyle: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
                                              middleText: "Are you sure you want to delete lead\n${lead.patientName}?",
                                              backgroundColor: Colors.white,
                                              radius: 20,
                                              confirm: TextButton(
                                                style: TextButton.styleFrom(backgroundColor: Colors.red),
                                                onPressed: () {
                                                  leadController.deleteLeadCAll(lead.leadID.toString());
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

          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {
              Get.to(addLeadScreen(from: "Add"));
            },
            backgroundColor: AppColors.appColor,
            elevation: Get.width/12,
            icon: Icon(Icons.add, color: Colors.white),
            label: Text(
              "Add New Lead",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        ),
      ),
    );
  }

  Widget buildStatusChip(String? status) {
    String text = "Running";
    Color color = Colors.grey;

    switch (status) {
      case "0":
        text = "Running"; color = Colors.blue; break;
      case "1":
        text = "Confirmed"; color = Colors.green; break;
      case "2":
        text = "Cancelled"; color = Colors.red; break;
      case "3":
        text = "Forwarded"; color = Colors.purple; break;
      default:
        text = "Unknown"; color = Colors.grey;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: Get.width/22, vertical: Get.width/44),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(Get.width/33),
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

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Get.width/66),
      child: Row(
        children: [
          Icon(icon, size: Get.width/18, color: AppColors.appColor),
          SizedBox(width: Get.width/44),
          Text(
            "$label: ",
            style: TextStyle(fontWeight: FontWeight.w600, color: Colors.grey[700]),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(color: AppColors.black, fontSize: Get.width/27),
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
        borderRadius: BorderRadius.circular(Get.width/44),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(Get.width/33),
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            shape: BoxShape.circle,
            border: Border.all(color: color.withOpacity(0.4)),
          ),
          child: Icon(icon, color: color, size: Get.width/15),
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
            BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: Get.width/44, offset: Offset(0, 6)),
          ],
        ),
        child: TextField(
          onChanged: (value) {
            leadController.getAllLeadCall(value, widget.from == "dash" ? "$date" : "", "", "");
          },
          decoration: InputDecoration(
            hintText: "Search Leads...",
            hintStyle: TextStyle(color: Colors.grey[600], fontSize: Get.width/22),
            prefixIcon: Icon(Icons.search, color: AppColors.appColor, size: Get.width/14),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          ),
        ),
      ),
    );
  }
}