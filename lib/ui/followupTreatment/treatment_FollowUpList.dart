import 'package:amrutalay/controller/treatment_FollowUp_Controller.dart';
import 'package:amrutalay/ui/treatment/treatmentList_Screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../controller/lead_FollowUp_Controller.dart';
import '../../controller/timer_controller.dart';
import 'add_TreatmentFollowup.dart';

class TreatmentFollowuplist extends StatefulWidget {
  String? treatID;
  String? treatmentFollowupID;
  String? status;

  TreatmentFollowuplist({this.treatID, this.treatmentFollowupID,this.status, Key? key})
      : super(key: key);

  @override
  State<TreatmentFollowuplist> createState() => _TreatmentFollowuplistState();
}

class _TreatmentFollowuplistState extends State<TreatmentFollowuplist> {
  TreatmentFollowUpController  treatmentFollowUpController = Get.put(TreatmentFollowUpController());
  final TimerController timerController = Get.find<TimerController>();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      treatmentFollowUpController.getTreatmentFollowupListData(GetStorage().read("TreatID"),"");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey1,
      appBar: AppBar(
        backgroundColor: AppColors.appColor,
        leading: IconButton(
          onPressed: () {
            Get.to(treatmentListScreen());
          },
          icon: Icon(Icons.arrow_back_ios, color: AppColors.white),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        ),
        centerTitle: true,
        title: Text(
          'Treatment Follow Up List',
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontFamily: "roboto",
            fontSize: Get.width / AppFontsSize.appHeaderTextSize,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Stack(
        children: [
          Obx(() {
            if (treatmentFollowUpController.isLoading1.value) {
              return displayLoader();
            }

            if (treatmentFollowUpController.treatmentFollowUpList.isEmpty) {
              return Center(
                child: Text(
                  'No Treatment Follow Up List Data Found',
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: Get.width / AppFontsSize.appRegularTextSize,
                    fontFamily: "roboto",
                  ),
                ),
              );
            }

            return ListView.builder(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).size.width / 5,
              ),
              itemCount: treatmentFollowUpController.treatmentFollowUpList.length,
              itemBuilder: (context, mainIndex) {
                final mainItem = treatmentFollowUpController.treatmentFollowUpList[mainIndex];

                return Column(
                  children: mainItem.data!.map((item) {
                    return Card(
                      color: Colors.white,
                      margin: EdgeInsets.all(Get.width / 25),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(Get.width / 20),
                      ),
                      elevation: 2,
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.all(Get.width / 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Person Name : ${item.personName}',
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontSize: Get.width / 18,
                                    fontFamily: "roboto",
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Divider(),
                                Text(
                                  'Patient Name : ${item.patientName}',
                                  style: TextStyle(
                                    color: AppColors.appColor,
                                    fontSize: Get.width /
                                        AppFontsSize.appRegularTextSize,
                                    fontFamily: "roboto",
                                  ),
                                ),
                                SizedBox(height: Get.width / 28),
                                /// Follow Up Details
                                Text(
                                  'Follow Up Details : ${item.followUpNo}',
                                  style: TextStyle(
                                    color: AppColors.grey,
                                    fontSize: Get.width /
                                        AppFontsSize.appRegularTextSize,
                                    fontFamily: "roboto",
                                  ),
                                ),
                                SizedBox(height: Get.width / 28),
                                // Text(
                                //   'Next Followup Date :${item.nextFollowupDate}',
                                //   style: TextStyle(
                                //     color: AppColors.grey,
                                //     fontSize: Get.width /
                                //         AppFontsSize.appRegularTextSize,
                                //     fontFamily: "roboto",
                                //   ),
                                // ),
                                SizedBox(height: Get.width / 28),
                                /// Status
                                Text(
                                  'Status : ${item.status}',
                                  style: TextStyle(
                                    color: AppColors.grey,
                                    fontSize: Get.width /
                                        AppFontsSize.appRegularTextSize,
                                    fontFamily: "roboto",
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Divider(height: Get.width / 35, color: AppColors.grey),

                          /// Bottom Row
                          Container(
                            padding: EdgeInsets.only(
                              left: Get.width / 20,
                              bottom: Get.width / 25,
                              right: Get.width / 20,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                /// Next Followup Date

                                if (mainIndex == 0)
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [

                                      Tooltip(
                                        message: 'Edit LeadFollowUp ',
                                        child: IconButton(
                                          onPressed: () {
                                            GetStorage().write("followUpNo", item.followUpNo.toString());
                                            GetStorage().write("PatientName", item.patientName.toString());
                                            GetStorage().write("TreatID", item.treatID.toString());
                                            print("TreatID ====>${item.treatID.toString()}");
                                            print("TreatID ====>${item.treatmentFollowupID.toString()}");
                                            Get.to(
                                              AddTreatmentFollowUp(
                                                treatID: item.treatID.toString(),
                                                treatmentChildID: item.treatmentChildID.toString(),
                                                treatmentFollowupID: item.treatmentFollowupID.toString(),
                                                patientName: item.patientName.toString(),
                                                personName: item.personName.toString(),
                                                crBy: item.crBy.toString(),
                                                status: item.status.toString(),
                                                followUpNo: item.followUpNo.toString(),
                                                from: "Edit",
                                              ),
                                            );
                                            // quotationController.getQuotationTermsAndConditionCall("", "");
                                            // quotationController.getTermsAndConditionsCall(quotation.termsAndCondID ?? '');
                                          },
                                          icon: Container(
                                            padding:  EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color: AppColors.appColor,
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            child:  Icon(
                                              Icons.edit_note_outlined,
                                              color: AppColors.white,
                                              size: Get.width/18,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: Get.width/44),

                                      Tooltip(
                                        message: 'Delete LeadFollowUp ',
                                        child: IconButton(
                                          onPressed: () {
                                            Get.defaultDialog(
                                              title: 'Delete Patient ',
                                              titleStyle:  TextStyle(
                                                fontFamily: 'roboto',
                                                fontWeight: FontWeight.bold,
                                                color: AppColors.black,
                                              ),
                                              middleText:
                                              'Are you sure you want to delete Patient  ${item.personName}?',
                                              middleTextStyle:  TextStyle(
                                                fontFamily: 'roboto',
                                                fontSize: Get.width/22,
                                              ),
                                              backgroundColor: Colors.white,
                                              radius: Get.width*0.1,
                                              actions: [
                                                TextButton(
                                                  onPressed: () {
                                                    print("TreatID${item.treatID}");
                                                    treatmentFollowUpController.deleteTreatmentFollowupCAll(
                                                        item.treatmentFollowupID.toString());
                                                    Get.back();
                                                  },
                                                  child: Container(
                                                    padding: EdgeInsets.symmetric(
                                                      horizontal: Get.width * 0.05,
                                                      vertical: Get.width * 0.025,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: AppColors.appColor,
                                                      borderRadius: BorderRadius.circular(8),
                                                    ),
                                                    child:  Text(
                                                      'Yes',
                                                      style: TextStyle(
                                                        color: AppColors.white,
                                                        fontFamily: 'roboto',
                                                        fontSize: Get.width/26,
                                                      ),
                                                    ),
                                                  ),
                                                ),

                                                TextButton(
                                                  onPressed: () => Get.back(),
                                                  child: Container(
                                                    padding: EdgeInsets.symmetric(
                                                      horizontal: Get.width * 0.05,
                                                      vertical: Get.width * 0.025,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: AppColors.grey,
                                                      borderRadius: BorderRadius.circular(8),
                                                    ),
                                                    child:  Text(
                                                      'No',
                                                      style: TextStyle(
                                                        color: AppColors.white,
                                                        fontFamily: 'roboto',
                                                        fontSize: Get.width/26,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            );
                                          },
                                          icon: Container(
                                            padding:  EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color: Colors.red ,
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            child:  Icon(
                                              Icons.delete_outline,
                                              color: AppColors.white,
                                              size: Get.width/18,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                /// EDIT BUTTON
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                );
              },
            );
          }),
          Obx(() => treatmentFollowUpController.isLoading2.value
              ? displayLoader()
              : SizedBox.shrink()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.appColor,
        child: Icon(Icons.add, color: AppColors.white),
        onPressed: () {
          Get.to(AddTreatmentFollowUp(
              from: "Add"));
        },
      ),
    );
  }
}
