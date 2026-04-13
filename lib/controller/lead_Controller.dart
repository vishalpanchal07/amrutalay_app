import 'package:amrutalay/controller/patient_Controller.dart';
import 'package:amrutalay/model/getAllLead_Model.dart';
import 'package:amrutalay/model/getLeadByID_Model.dart';
import 'package:amrutalay/model/lead_Child_Model.dart';
import 'package:amrutalay/ui/lead/leadList_Screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../common/app_string.dart';
import '../model/add_Lead_Model.dart';
import '../model/deleteLead_Model.dart';

class LeadController extends GetxController {
  TextEditingController leadNoController = TextEditingController();
  TextEditingController patientNameController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController leadDateController = TextEditingController();
  TextEditingController dateofBirthController = TextEditingController();
  TextEditingController alternateMobileNoController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController centreNameController = TextEditingController();
  TextEditingController referenceNameController = TextEditingController();
  TextEditingController referenceNoController = TextEditingController();
  TextEditingController diseaseController = TextEditingController();
  TextEditingController diseaseIdController = TextEditingController();
  TextEditingController cityController = TextEditingController();

  PatientController patientController = Get.put(PatientController());

  RxList<GetAllLeadModel> getAllLeadList = <GetAllLeadModel>[].obs;
  late Future<GetAllLeadModel> getAllLeadListObs;

  RxList<GetLeadByIDModel> getLeadByIDList = <GetLeadByIDModel>[].obs;
  late Future<GetLeadByIDModel> getLeadByIDListObs;

  RxList<DeleteLeadModel> deleteLeadList = <DeleteLeadModel>[].obs;
  late Future<DeleteLeadModel> deleteLeadListObs;

  RxList<AddLeadModel> addLeadList = <AddLeadModel>[].obs;
  late Future<AddLeadModel> addLeadListObs;

  RxList<LeadChildModel> leadChildList = <LeadChildModel>[].obs;
  var leadChildSavedList = <Map<String, dynamic>>[].obs;
  // For edit mode
  var isEditMode = false.obs;
  var editSrNo = "".obs;
  RxString selectedState = "Select State".obs;
  RxString selectedStateID = "".obs;
  RxString selectedDiseaseID = "".obs;

  RxString selectedCity = "Select City".obs;
  RxString selectedCityID = "".obs;
  var isLoading1 = false.obs;
  var isLoading2 = false.obs;
  var isLoading3 = false.obs;
  var isLoading4 = false.obs;
  var isLoading5 = false.obs;
  var isLoading6 = false.obs;

  final List<String> statusList = ["Running", "Confirm", "Cancel", "Forwarded"];
  String statusId = "0";

  RxString status = "Running".obs;
  final Map<String, String> statusModeMap = {
    "Running": "0",
    "Confirm": "1",
    "Cancel": "2",
    "Forwarded": "3",
  };

  void addLeadChild(String diseaseName, String diseaseID) {
    String newSrNo = (leadChildList.length + 1).toString();

    leadChildList.add(LeadChildModel(CoSrno: newSrNo, DiseaseName: diseaseName, DiseaseID: diseaseID));

    leadChildSavedList.add({
      "CoSrno": newSrNo,
      "DiseaseName": diseaseName,
      "DiseaseID": diseaseID,
    });

    update();
  }

  void editLeadChild(String coSrno, String diseaseName, String diseaseID) {
    int index = leadChildList.indexWhere((c) => c.CoSrno == coSrno);

    if (index != -1) {
      leadChildList[index] = LeadChildModel(CoSrno: coSrno, DiseaseName: diseaseName, DiseaseID: diseaseID);

      leadChildSavedList[index] = {
        "CoSrno": coSrno,
        "DiseaseName": diseaseName,
        "DiseaseID": diseaseID,
      };

      isEditMode(false);
      diseaseController.clear();
      update();
    }
  }

  void deleteLeadChild(String srNo) {
    int index = leadChildList.indexWhere((e) => e.CoSrno == srNo);

    if (index != -1) {
      leadChildList.removeAt(index);
      leadChildSavedList.removeAt(index);
    }

    // Re-arrange SrNo
    for (int i = 0; i < leadChildList.length; i++) {
      leadChildList[i].CoSrno = (i + 1).toString();
      leadChildSavedList[i]["CoSrno"] = (i + 1).toString();
    }

    update();
  }

  void addLeadCall(
    String LeadID,
    String LeadNo,
    String LeadDate,
    String PatientName,
    String MobileNo,
    String AltMobileNo,
    String Email,
    String CityID,
    String StateID,
    String RefName,
    String RefNo,
    String Status,
    String City,
    String DateofBirth,
    String CentreName,
    String CreatedBy,
    List<Map<String, dynamic>> LeadChilds,
    String from,
    // String createdDate,
  ) {
    isLoading5(true);
    addLeadListObs = APICall().addLeadResponse(
      LeadID,
      LeadNo,
      LeadDate,
      PatientName,
      MobileNo,
      AltMobileNo,
      Email,
      CityID,
      StateID,
      RefName,
      RefNo,
      Status,
      City,
      DateofBirth,
      CentreName,
      CreatedBy,
      LeadChilds,
    );
    addLeadListObs.then((value) {
      isLoading5(false);
      update();
      if (value.status == 200) {
        Get.snackbar(
          'Alert',
          "Data Added SuccessFully",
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
          backgroundColor: Colors.green,
        );
        getAllLeadCall("","","","");
        Get.offAll(leadListScreen());
      } else {
        Get.snackbar(
          'Alert',
          value.message.toString(),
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

  void editLeadCall(
    String LeadID,
    String LeadNo,
    String LeadDate,
    String PatientName,
    String MobileNo,
    String AltMobileNo,
    String Email,
    String CityID,
    String StateID,
    String RefName,
    String RefNo,
    String Status,
    String City,
    String DateofBirth,
    String CentreName,
    String CreatedBy,
    List<Map<String, dynamic>> LeadChilds,
    String from,
  ) {
    isLoading5(true);
    addLeadListObs = APICall().editLeadResponse(
      LeadID,
      LeadNo,
      LeadDate,
      PatientName,
      MobileNo,
      AltMobileNo,
      Email,
      CityID,
      StateID,
      RefName,
      RefNo,
      Status,
      City,
      DateofBirth,
      CentreName,
      CreatedBy,
      LeadChilds,
    );

    addLeadListObs.then((value) {
      isLoading5(false);
      update();
      if (value.status == 200) {
        Get.snackbar(
          'Alert',
          "Data Updated SuccessFully",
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
          backgroundColor: Colors.green,
        );
        getAllLeadCall("","","","");
        Get.offAll(leadListScreen());
      } else {
        Get.snackbar(
          'Alert',
          value.message.toString(),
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

  void viewPatientCall(String LeadID) {
    isLoading1(true);
    getLeadByIDListObs = APICall().viewLeadResponse(LeadID);
    getLeadByIDListObs.then((value) {
      getLeadByIDList.add(value);

      isLoading1(false);
      update();
      if (value.status == 200) {
        patientController.getStateListData();
        patientController.getCityListData(selectedStateID.value);
        leadDateController.text = value.data![0].leadDate.toString();
        leadNoController.text = value.data![0].leadNo.toString();
        patientNameController.text = value.data![0].patientName.toString();
        mobileNoController.text = value.data![0].mobileNo.toString();
        emailController.text = value.data![0].email.toString();
        selectedState.value = value.data![0].stateName.toString();
        selectedStateID.value = value.data![0].stateID.toString();
        selectedCity.value = value.data![0].cityName.toString();
        selectedCityID.value = value.data![0].cityID.toString();
        dateofBirthController.text = value.data![0].dateofBirth.toString();
        alternateMobileNoController.text =
            value.data![0].altMobileNo.toString();
        referenceNameController.text = value.data![0].refName.toString();
        referenceNoController.text = value.data![0].refNo.toString();
        centreNameController.text = value.data![0].centreName.toString();
        status.value = value.data![0].status.toString();
        cityController.text = value.data![0].city.toString();


        // genderStatus.value = value.data![0].gender.toString();
        // genderStatusId = genderModeMap[genderStatus.value]!;
        print("Selected Status: ${status.value}");
        print("Selected StatusId: ${statusId}");
        final genderApi = value.data![0].status.toString().trim().toLowerCase();

        if (genderApi == "0" || genderApi == "Running") {
          status.value = "Running";
          statusId = "0";
        } else if (genderApi == "1" || genderApi == "Confirm") {
          status.value = "Confirm";
          statusId = "1";
        } else if (genderApi == "2" || genderApi == "Cancel") {
          status.value = "Cancel";
          statusId = "2";
        } else if (genderApi == "3" || genderApi == "Forwarded") {
          status.value = "Forwarded";
          statusId = "3";
        } else {
          status.value = "Running";
          statusId = "0";
        }
        leadChildList.clear();
        leadChildSavedList.clear();

        if (value.data![0].leadChilds != null) {
          int srNo = 1;
          for (var child in value.data![0].leadChilds!) {

            leadChildList.add(LeadChildModel(
              CoSrno: srNo.toString(),
              DiseaseName: child.leadDiseaseName.toString(),
              DiseaseID: child.diseaseID.toString(),
            ));

            leadChildSavedList.add({
              "CoSrno": srNo.toString(),
              "DiseaseName": child.leadDiseaseName.toString(),
              "DiseaseID": child.diseaseID.toString(),
            });

            srNo++;
          }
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

  getAllLeadCall(String SearchKeyword,String LeadTodayDate,String OverDueDate,String FollowupDate) async {
    isLoading6(true);
    getAllLeadListObs = APICall().getAllLeadResponse(SearchKeyword, LeadTodayDate, OverDueDate, FollowupDate);
    getAllLeadListObs.then((value) {
      getAllLeadList.clear();
      if (value.data != null) {
        getAllLeadList.addAll(
          value.data!.map((data) => GetAllLeadModel(data: [data])),
        );
      }
      isLoading6(false);
      update();
    });
  }

  // deleteLeadCAll(String leadID) async {
  //   isLoading6(true);
  //   try {
  //     deleteLeadListObs = APICall().deleteLeadResponse(leadID);
  //     deleteLeadListObs.then((value) {
  //       deleteLeadList.clear();
  //       isLoading6(false);
  //       update();
  //
  //       if (value.status.toString() == "200") {
  //         print("Lead deleted Successfully");
  //         Get.offAll(leadListScreen());
  //         Get.snackbar(
  //           'Alert',
  //           "Lead deleted Successfully",
  //           colorText: AppColors.white,
  //           backgroundColor: Colors.green,
  //         );
  //       } else if( value.status.toString() == "201") {
  //         print("Error: Unknown response");
  //         Get.snackbar(
  //           "Error",
  //           "Failed to delete Lead",
  //           colorText: AppColors.white,
  //           backgroundColor: Colors.orange,
  //         );
  //       }
  //       else {
  //         print("Error: Unknown response");
  //         Get.snackbar(
  //           "Error",
  //           "Failed to delete Lead",
  //           colorText: AppColors.white,
  //           backgroundColor: Colors.orange,
  //         );
  //       }
  //
  //     });
  //   } catch (e) {
  //     isLoading6(false);
  //     print("Exception in deletePatientCAll: $e");
  //     Get.snackbar(
  //       "Error",
  //       "Failed to delete Patient",
  //       colorText: AppColors.white,
  //       backgroundColor: Colors.red,
  //     );
  //   }
  // }
  deleteLeadCAll(String leadID) async {
    isLoading6(true);

    try {
      deleteLeadListObs = APICall().deleteLeadResponse(leadID);

      deleteLeadListObs.then((value) {
        deleteLeadList.clear();
        isLoading6(false);
        update();

        final status = value.status.toString();

        if (status == "200") {
          print("Lead deleted Successfully");

          Get.offAll(leadListScreen());
          Get.snackbar(
            'Success',
            "Lead deleted successfully",
            colorText: AppColors.white,
            backgroundColor: Colors.green,
          );
        }

        /// 🛑 NEW: STATUS 201 → CANNOT DELETE (FOLLOW-UP EXISTS)
        else if (status == "201") {
          print("Error: Lead has follow-up, cannot delete");

          Get.snackbar(
            "Cannot Delete",
            "This lead has follow-up entries. Please delete follow-ups first.",
            colorText: AppColors.white,
            backgroundColor: Colors.red,
            duration: Duration(seconds: 3),
          );
        }

        else {
          print("Unknown Error");
          Get.snackbar(
            "Error",
            "Failed to delete lead",
            colorText: AppColors.white,
            backgroundColor: Colors.red,
          );
        }
      });
    } catch (e) {
      isLoading6(false);
      print("Exception in deleteLeadCAll: $e");

      Get.snackbar(
        "Error",
        "Something went wrong. Please try again.",
        colorText: AppColors.white,
        backgroundColor: Colors.red,
      );
    }
  }

  clearLead (){
    leadNoController.clear();
    leadDateController.clear();
    patientNameController.clear();
    mobileNoController.clear();
    emailController.clear();
    selectedState.value = "Select State";
    selectedStateID.value = "";
    selectedCity.value = "Select City";
    selectedCityID.value = "";
    dateofBirthController.clear();
    alternateMobileNoController.clear();
    referenceNameController.clear();
    referenceNoController.clear();
    centreNameController.clear();
    status.value = "Running";
    statusId = "0";
    leadChildList.clear();
    leadChildSavedList.clear();
    update();
  }
}
