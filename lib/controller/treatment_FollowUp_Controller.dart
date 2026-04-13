import 'package:amrutalay/model/add_TreatmentFollowUps_Model.dart';
import 'package:amrutalay/model/deleteTreatmentFollowUps_Model.dart';
import 'package:amrutalay/model/getAllTreatmentFollowUps_Model.dart';
import 'package:amrutalay/model/getTreatmentFollowUpsByID_Model.dart';
import 'package:amrutalay/model/getTreatmentFollowUpsData_Model.dart';
import 'package:amrutalay/model/treatment_FollowUpChild_Model.dart';
import 'package:amrutalay/model/updateTreatmentFollowUps_Model.dart';
import 'package:amrutalay/ui/followupTreatment/add_TreatmentFollowup.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../common/app_string.dart';
import '../ui/followupTreatment/treatment_FollowUpList.dart';
import 'dasboard_controller.dart';

class TreatmentFollowUpController extends GetxController {

  RxList<GetTreatmentFollowUpsByIDModel> getTreatmentFollowUpsByIDList = <GetTreatmentFollowUpsByIDModel>[].obs;
  late Future<GetTreatmentFollowUpsByIDModel> getTreatmentFollowUpsByIDObs;

  RxList<AddTreatmentFollowUpsModel> addTreatmentFollowUp = <AddTreatmentFollowUpsModel>[].obs;
  late Future<AddTreatmentFollowUpsModel> addTreatmentFollowUpObs;
  RxList<GetAllTreatmentFollowUpsModel> treatmentFollowUpList = <GetAllTreatmentFollowUpsModel>[].obs;
  late Future<GetAllTreatmentFollowUpsModel> treatmentFollowUpObs;

RxList<UpdateTreatmentFollowUpsModel> updateTreatmentFollowUp = <UpdateTreatmentFollowUpsModel>[].obs;
  late Future<UpdateTreatmentFollowUpsModel> updateTreatmentFollowUpObs;
  RxList<DeleteTreatmentFollowUpsModel> deleteFollowUpTreatmentList = <DeleteTreatmentFollowUpsModel>[].obs;
  late Future<DeleteTreatmentFollowUpsModel> deleteFollowUpTreatmentListObs;
  RxList<TreatmentFollowupChildModel> treatmentFollowupChildList = <TreatmentFollowupChildModel>[].obs;
  var treatmentChildFollowupSavedList = <Map<String, dynamic>>[].obs;
  RxList<GetTreatmentFollowUpsDataModel> getTreatmentFollowUpsData = <GetTreatmentFollowUpsDataModel>[].obs;
  late Future<GetTreatmentFollowUpsDataModel> getTreatmentFollowUpsDataObs;

  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var isLoading2 = false.obs;
  var isLoading3 = false.obs;
  var isLoading4 = false.obs;
  var isLoading5 = false.obs;

  DashBoardController _dashBoardController = Get.put(DashBoardController());
  final List<String> dropdownValues = ['RUNNING', 'CANCLE', 'CONFIRM'];
  String selectedValue = 'RUNNING';


  TextEditingController diseaseNameController = TextEditingController();
  TextEditingController patientNameController = TextEditingController();
  TextEditingController treatmentNameController = TextEditingController();
  TextEditingController termsNameController = TextEditingController();
  TextEditingController medicineDetailsController = TextEditingController();
  TextEditingController followupDetailsController = TextEditingController();
  TextEditingController departMentController = TextEditingController();
  TextEditingController personNameController = TextEditingController();
  TextEditingController followUpController = TextEditingController();
  TextEditingController nextFollowupController = TextEditingController();
  TextEditingController crByController = TextEditingController();
  TextEditingController statusController = TextEditingController();
  TextEditingController followUpNoController = TextEditingController();
  TextEditingController followupDateController = TextEditingController();

  // void addFollowupChild({
  //   required String diseaseName,
  //   required String treatmentType,
  //   required String termsName,
  //   required String medicineDetails,
  //   required String followupDetails,
  //   required String followupDate,
  //   required String nextFollowupVisitDate,
  // }) {
  //   int newSrNo = treatmentFollowupChildList.length + 1;
  //
  //   var child = TreatmentFollowupChildModel(
  //     coSrno: newSrNo.toString(),
  //     diseaseName: diseaseName,
  //     treatmentType: treatmentType,
  //     termsName: termsName,
  //     medicineDetails: medicineDetails,
  //     followupDetails: followupDetails,
  //     followupDate: followupDate,
  //     nextFollowupVisitDate: nextFollowupVisitDate,
  //   );
  //
  //   treatmentFollowupChildList.add(child);
  //
  //   treatmentChildFollowupSavedList.add({
  //     "CoSrno": newSrNo.toString(),
  //     "DiseaseName": diseaseName,
  //     "TreatmentType": treatmentType,
  //     "TermsName": termsName,
  //     "MedicineDetails": medicineDetails,
  //     "FollowupDetails": followupDetails,
  //     "FollowupDate": followupDate,
  //     "NextFollowupVisitDate": nextFollowupVisitDate,
  //   });
  //
  //   update();
  // }
  void addFollowupChild({
    required String diseaseName,
    required String treatmentType,
    required String termsName,
    required String medicineDetails,
    required String followupDetails,
    required String followupDate,
    required String nextFollowupVisitDate,
  }) {
    String tempId = "temp_${DateTime.now().millisecondsSinceEpoch}";

    final child = TreatmentFollowupChildModel(
      coSrno: tempId,
      diseaseName: diseaseName,
      treatmentType: treatmentType,
      termsName: termsName,
      medicineDetails: medicineDetails,
      followupDetails: followupDetails,
      followupDate: followupDate,
      nextFollowupVisitDate: nextFollowupVisitDate,
    );

    treatmentFollowupChildList.add(child);
    treatmentChildFollowupSavedList.add({
      "CoSrno": tempId,
      "DiseaseName": diseaseName,
      "TreatmentType": treatmentType,
      "TermsName": termsName,
      "MedicineDetails": medicineDetails,
      "FollowupDetails": followupDetails,
      "FollowupDate": followupDate,
      "NextFollowupVisitDate": nextFollowupVisitDate,
    });

    update();
  }
  void editFollowupChild({
    required String coSrno,
    required String diseaseName,
    required String treatmentType,
    required String termsName,
    required String medicineDetails,
    required String followupDetails,
    required String followupDate,
    required String nextFollowupVisitDate,
  }) {
    int index = treatmentFollowupChildList.indexWhere((e) => e.coSrno == coSrno);

    if (index == -1) return;

    treatmentFollowupChildList[index] = TreatmentFollowupChildModel(
      coSrno: coSrno,
      diseaseName: diseaseName,
      treatmentType: treatmentType,
      termsName: termsName,
      medicineDetails: medicineDetails,
      followupDetails: followupDetails,
      followupDate: followupDate,
      nextFollowupVisitDate: nextFollowupVisitDate,
    );

    treatmentChildFollowupSavedList[index] = {
      "CoSrno": coSrno,
      "DiseaseName": diseaseName,
      "TreatmentType": treatmentType,
      "TermsName": termsName,
      "MedicineDetails": medicineDetails,
      "FollowupDetails": followupDetails,
      "FollowupDate": followupDate,
      "NextFollowupVisitDate": nextFollowupVisitDate,
    };

    update();
  }
  void deleteFollowupChild(String coSrno) {
    int index = treatmentFollowupChildList.indexWhere((e) => e.coSrno == coSrno);

    if (index == -1) return;

    treatmentFollowupChildList.removeAt(index);
    treatmentChildFollowupSavedList.removeAt(index);

    // Re-arrange SrNo
    for (int i = 0; i < treatmentFollowupChildList.length; i++) {
      treatmentFollowupChildList[i].coSrno = (i + 1).toString();
      treatmentChildFollowupSavedList[i]["CoSrno"] = (i + 1).toString();
    }

    update();
  }

  void addTreatmentFollowupCall(
    String treatmentFollowupID,
    String treatID,
    String treatmentChildID,
    String patientName,
    String personName,
    String crBy,
    String status,
    String followUpNo,
    List<Map<String, dynamic>> followupFileChilds,
    String from,
  ) {
    isLoading(true);
    addTreatmentFollowUpObs = APICall().addTreatmentFollowUpResponse(
      treatmentFollowupID,
      treatID,
      treatmentChildID,
      patientName,
      personName,
      crBy,
      status,
      followUpNo,
      followupFileChilds,
    );
    addTreatmentFollowUpObs.then((value) {
      addTreatmentFollowUp.add(value);
      isLoading(false);
      update();
      if (value.status == 200) {
        Get.snackbar(
          'Alert',
          value.message.toString(),
          colorText: AppColors.white,
          backgroundColor: Colors.green,
        );
        Get.offAll(TreatmentFollowuplist());
        getTreatmentFollowupListData(GetStorage().read("TreatID").toString(),"");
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

  void editTreatmentFollowupCall(
    String treatmentFollowupID,
    String treatID,
    String treatmentChildID,
    String patientName,
    String personName,
    String crBy,
    String status,
    String followUpNo,
    List<Map<String, dynamic>> followupFileChilds,
    String from,
  ) {
    isLoading(true);
    updateTreatmentFollowUpObs = APICall().editTreatmentFollowUpResponse(
      treatmentFollowupID,
      treatID,
      treatmentChildID,
      patientName,
      personName,
      crBy,
      status,
      followUpNo,
      followupFileChilds,
    );
    updateTreatmentFollowUpObs.then((value) {
      updateTreatmentFollowUp.add(value);
      isLoading(false);
      update();
      if (value.status == 200) {
        Get.snackbar(
          'Alert',
          value.message.toString(),
          colorText: AppColors.white,
          backgroundColor: Colors.green,
        );
        Get.offAll(TreatmentFollowuplist());
        getTreatmentFollowupListData(GetStorage().read("TreatID").toString(),"");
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

  getTreatmentFollowupListData(String TreatID, String Status) async {
    isLoading1(true);
    treatmentFollowUpList.clear();
    treatmentFollowUpObs = APICall().treatmentFollowUpListResponse(TreatID, Status);
    treatmentFollowUpObs.then((value) {
      if (value.data != null) {
        treatmentFollowUpList.addAll(
          value.data!.map((data) => GetAllTreatmentFollowUpsModel(data: [data])),
        );
      }
      isLoading1(false);
      update();
    });
  }
  // getTreatmentFollowUpChildListData(String TreatID) async {
  //   isLoading5(true);
  //   getTreatmentFollowUpsData.clear();
  //   getTreatmentFollowUpsDataObs = APICall().getTreatmentFollowUpsDataResponse(TreatID);
  //   getTreatmentFollowUpsDataObs.then((value) {
  //     if (value.data != null) {
  //       getTreatmentFollowUpsData.addAll(
  //         value.data!.map((data) => GetTreatmentFollowUpsDataModel(data: [data])),
  //       );
  //     }
  //     isLoading5(false);
  //     update();
  //   });
  // }
  Future<void> getTreatmentFollowUpChildListData(String treatID) async {
    try {
      isLoading5(true);
      getTreatmentFollowUpsData.clear();

      final response = await APICall().getTreatmentFollowUpsDataResponse(treatID);

      if (response.status == 200 && response.data != null) {
        getTreatmentFollowUpsData.addAll(
          response.data!.map((item) => GetTreatmentFollowUpsDataModel(data: [item])),
        );
      }
    } catch (e) {
      print("Error loading child data: $e");
    } finally {
      isLoading5(false);
      update(); // ye ab bhi chalega, lekin ab data ready hai
    }
  }
  deleteTreatmentFollowupCAll(String treatmentFollowupID) async {
    isLoading3(true);
    try {
      deleteFollowUpTreatmentListObs = APICall().deleteTreatmentFollowUpResponse(treatmentFollowupID);
      deleteFollowUpTreatmentListObs.then((value) {
        deleteFollowUpTreatmentList.clear();
        isLoading3(false);
        update();

        if (value.status == 200) {
          print("Treatment FollowUp deleted Successfully");
          Get.offAll(getTreatmentFollowupListData(GetStorage().read("TreatID").toString(),""));
          Get.snackbar(
            'Alert',
            "Treatment FollowUp deleted Successfully",
            colorText: AppColors.white,
            backgroundColor: Colors.green,
          );
        } else {
          print("Error: Unknown response");
          Get.snackbar(
            "Error",
            "Failed to delete deleteTreatmentFollowupCAll",
            colorText: AppColors.white,
            backgroundColor: Colors.orange,
          );
        }
      });
    } catch (e) {
      isLoading3(false);
      print("Exception in deleteTreatmentFollowupCAll: $e");
      Get.snackbar(
        "Error",
        "Failed to delete deleteFollowupLead",
        colorText: AppColors.white,
        backgroundColor: Colors.red,
      );
    }
  }

  void viewTreatmentFollowupCall(String TreatmentFollowupID) {
    isLoading4(true);
    getTreatmentFollowUpsByIDObs = APICall().viewTreatmentFollowUpResponse(TreatmentFollowupID);
    getTreatmentFollowUpsByIDObs.then((value) {
      getTreatmentFollowUpsByIDList.add(value);

      isLoading4(false);
      update();
      if (value.status == 200) {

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
