import 'package:amrutalay/model/GgtLeadFollowUpById_Model.dart';
import 'package:amrutalay/model/delete_LeadFollowUp_Model.dart';
import 'package:amrutalay/ui/followupLead/leadFollowUp_ListScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get_storage/get_storage.dart';

import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../common/app_string.dart';
import '../model/add_LeadFollowUp_Model.dart';
import '../model/edit_Lead_Followup_Model.dart';
import '../model/leadFollowUp_Model.dart';
import 'dasboard_controller.dart';

class LeadFollowUpController extends GetxController {
  RxList<AddLeadFollowUpModel> addLeadFollowList = <AddLeadFollowUpModel>[].obs;
  late Future<AddLeadFollowUpModel> addLeadFollowObs;
  RxList<UpdateLeadFollowUpModel> editLeadFollowList =
      <UpdateLeadFollowUpModel>[].obs;
  late Future<UpdateLeadFollowUpModel> editLeadFollowListObs;
  RxList<LeadFollowUpModel> leadFollowUpList = <LeadFollowUpModel>[].obs;
  late Future<LeadFollowUpModel> leadFollowUpObs;
  RxList<DeleteLeadFollowUpModel> deleteFollowUpLeadList = <DeleteLeadFollowUpModel>[].obs;
  late Future<DeleteLeadFollowUpModel> deleteFollowUpLeadListObs;
  RxList<GetLeadFollowUpByIdModel> getFollowUpLeadByIDList = <GetLeadFollowUpByIdModel>[].obs;
  late Future<GetLeadFollowUpByIdModel> getFollowUpLeadByIDListObs;


  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var isLoading2 = false.obs;
  var isLoading3 = false.obs;
  var isLoading4 = false.obs;

  DashBoardController _dashBoardController = Get.put(DashBoardController());
  final List<String> dropdownValues = ['RUNNING', 'CONFIRM', 'REJECTED'];
  String selectedValue = 'RUNNING';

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
        Get.to(LeadFollowUpList());
         Get.offAll(getLeadFollowListData(GetStorage().read("LeadID").toString(), ""));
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
        Get.to(LeadFollowUpList());
        Get.offAll(getLeadFollowListData(GetStorage().read("LeadID").toString(), ""));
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

  getLeadFollowListData(String LeadID, String Status) async {
    isLoading1(true);
    leadFollowUpList.clear();
    leadFollowUpObs = APICall().leadFollowUpListResponse(LeadID, Status);
    leadFollowUpObs.then((value) {
      if (value.data != null) {
        leadFollowUpList
            .addAll(value.data!.map((data) => LeadFollowUpModel(data: [data])));
      }
      isLoading1(false);
      update();
    });
  }
  deleteFollowUpLeadCAll(String leadFollowUpID) async {
    isLoading3(true);
    try {
      deleteFollowUpLeadListObs = APICall().deleteFollowUpLeadResponse(leadFollowUpID);
      deleteFollowUpLeadListObs.then((value) {
        deleteFollowUpLeadList.clear();
        isLoading3(false);
        update();

        if (value.status == 200) {
          print("Lead FollowUp deleted Successfully");
          Get.offAll(LeadFollowUpList(leadId: GetStorage().read("LeadID").toString(),));
          Get.snackbar(
            'Alert',
            "Lead FollowUp deleted Successfully",
            colorText: AppColors.white,
            backgroundColor: Colors.green,
          );
        } else {
          print("Error: Unknown response");
          Get.snackbar(
            "Error",
            "Failed to delete deleteFollowupLeadCAll",
            colorText: AppColors.white,
            backgroundColor: Colors.orange,
          );
        }
      });
    } catch (e) {
      isLoading3(false);
      print("Exception in deleteFollowupLeadCAll: $e");
      Get.snackbar(
        "Error",
        "Failed to delete deleteFollowupLead",
        colorText: AppColors.white,
        backgroundColor: Colors.red,
      );
    }
  }

  void viewPatientCall(String LeadFollowUpId) {
    isLoading4(true);
    getFollowUpLeadByIDListObs = APICall().viewFollowUpLeadResponse(LeadFollowUpId);
    getFollowUpLeadByIDListObs.then((value) {
      getFollowUpLeadByIDList.add(value);

      isLoading4(false);
      update();
      if (value.status == 200) {


        leadNoController.text = value.data![0].leadNo.toString();
        patientNameController.text = value.data![0].patientName.toString();
        diseaseNameController.text = value.data![0].diseaseName.toString();
        followupDetailsController.text = value.data![0].followupDetails.toString();
        personNameController.text = value.data![0].personName.toString();
        nextFollowupController.text = value.data![0].nextFollowupDate.toString();
        followupDateController.text = value.data![0].followupDate.toString();
        statusController.text = value.data![0].status.toString();
        followUpNoController.text = value.data![0].followUpNo.toString();
        selectedValue = value.data![0].status.toString();


        final genderApi = value.data![0].status.toString().trim().toLowerCase();

        String apiStatus = genderApi.toString().toUpperCase();

        if (dropdownValues.contains(apiStatus)) {
          selectedValue = apiStatus;
        } else {
          selectedValue = "RUNNING"; // default
        }







        update();
      } else {
        Get.snackbar(
          'Alert',
          AppStrings.NOT_DATA.toString(),
          mainButton: TextButton(
            onPressed: () {
              Get.back();
            },
            child: Text(
              'Close',
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          icon: Icon(Icons.notification_add, color: AppColors.white),
          colorText: AppColors.white,
          backgroundColor: Colors.red,
        );
      }
    });
  }
}