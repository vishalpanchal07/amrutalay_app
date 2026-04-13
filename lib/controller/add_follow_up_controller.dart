import 'package:amrutalay/model/add_LeadFollowUp_Model.dart';
import 'package:amrutalay/model/edit_Lead_Followup_Model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../model/add_follow_up_model.dart';
import '../model/edit_follow_up_model.dart';
import 'dasboard_controller.dart';

class AddFollowUpController extends GetxController {
  RxList<AddLeadFollowUpModel> addLeadFollowList = <AddLeadFollowUpModel>[].obs;
  late Future<AddLeadFollowUpModel> addLeadFollowObs;
  RxList<UpdateLeadFollowUpModel> editLeadFollowList =
      <UpdateLeadFollowUpModel>[].obs;
  late Future<UpdateLeadFollowUpModel> editLeadFollowListObs;
  var isLoading = false.obs;

  DashBoardController _dashBoardController = Get.put(DashBoardController());

  TextEditingController leadNoController = TextEditingController();
  TextEditingController patientNameController = TextEditingController();
  TextEditingController diseaseNameController = TextEditingController();
  TextEditingController followupDetailsController = TextEditingController();
  TextEditingController departMentController = TextEditingController();
  TextEditingController personNameController = TextEditingController();
  TextEditingController followUpController = TextEditingController();
  TextEditingController nextFollowupController = TextEditingController();
  TextEditingController crByController = TextEditingController();
  TextEditingController statusController = TextEditingController();
  TextEditingController followUpNoController = TextEditingController();
  TextEditingController followupDateController = TextEditingController();

  void addLeadFollowCall(
    String leadFollowUpID,
    String leadID,
    String leadNo,
    String patientName,
    String diseaseName,
    String followupDetails,
    String personName,
    String nextFollowupVisitDate,
    String crBy,
    String status,
    String followUpNo,
    String followupDate,
    String from,
  ) {
    isLoading(true);
    addLeadFollowObs = APICall().addLeadFollowUpResponse(
      leadFollowUpID,
      leadID,
      leadNo,
      patientName,
      diseaseName,
      followupDetails,
      personName,
      nextFollowupVisitDate,
      crBy,
      status,
      followUpNo,
      followupDate,
    );
    addLeadFollowObs.then((value) {
      addLeadFollowList.add(value);
      isLoading(false);
      update();
      if (value.status == 200) {
        Get.snackbar(
          'Alert',
          value.message.toString(),
          colorText: AppColors.white,
          backgroundColor: Colors.green,
        );

        // Get.offAll(SiteVisitScreen());
      } else if (value.status == 201) {
        Get.snackbar(
          'Alert',
          value.message.toString(),
          colorText: AppColors.white,
          backgroundColor: Colors.red,
        );
      }
    });
  }

  void editFollowUpListCall(
      String leadFollowUpID,
      String leadID,
      String leadNo,
      String patientName,
      String diseaseName,
      String followupDetails,
      String personName,
      String nextFollowupVisitDate,
      String crBy,
      String status,
      String followUpNo,
      String followupDate,
      String from,
  ) {
    isLoading(true);
    editLeadFollowListObs = APICall().editLeadFollowUpResponse(
      leadFollowUpID,
      leadID,
      leadNo,
      patientName,
      diseaseName,
      followupDetails,
      personName,
      nextFollowupVisitDate,
      crBy,
      status,
      followUpNo,
      followupDate,
    );
    editLeadFollowListObs.then((value) {
      editLeadFollowList.add(value);
      isLoading(false);
      update();
      if (value.status == 200) {
        Get.snackbar(
          'Alert',
          value.message.toString(),
          colorText: AppColors.white,
          backgroundColor: Colors.green,
        );

        // Get.offAll(SiteVisitScreen());
      } else if (value.status == 201) {
        Get.snackbar(
          'Alert',
          value.message.toString(),
          colorText: AppColors.white,
          backgroundColor: Colors.red,
        );
      }
    });
  }
}
