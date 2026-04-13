import 'package:amrutalay/ui/disease/diseaseList_Screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../common/app_string.dart';
import '../model/add_Disesase_Model.dart';
import '../model/deleteDisease_Model.dart';
import '../model/getAllDisease_Model.dart';
import '../model/getDiseaseByID_Model.dart';

class DiseaseController extends GetxController {
  TextEditingController diseaseNameController = TextEditingController();
  TextEditingController remarksController = TextEditingController();





  RxList<GetDiseaseByIDModel> viewDiseaseList = <GetDiseaseByIDModel>[].obs;
  late Future<GetDiseaseByIDModel> viewDiseaseObs;
  RxList<AddDiseaseModel> addDiseaseList = <AddDiseaseModel>[].obs;
  late Future<AddDiseaseModel> addDiseaseObs;
  RxList<DeleteDiseaseModel> deleteDiseaseList = <DeleteDiseaseModel>[].obs;
  late Future<DeleteDiseaseModel> deleteDiseaseObs;
  RxList<GetAllDiseaseModel> getAllDiseaseList = <GetAllDiseaseModel>[].obs;
  late Future<GetAllDiseaseModel> getAllDiseaseObs;



  RxString selectedState = "Select State".obs;
  RxString selectedStateID = "".obs;

  RxString selectedCity = "Select City".obs;
  RxString selectedCityID = "".obs;


  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var isLoading2 = false.obs;
  var isLoading3 = false.obs;
  var isLoading5 = false.obs;
  var isLoading6 = false.obs;
  var isLoading7 = false.obs;
  var hasData = false.obs;



  void addDiseaseCall(
      String diseaseID,
      String diseaseName,
      String remarks,
      String status,
      String createdBy,
      String from,
      // String createdDate,
      ) {
    isLoading5(true);
    addDiseaseObs = APICall().addDiseaseEntryResponse(diseaseID, diseaseName, remarks, status, createdBy,
      //  createdDate
    );

    addDiseaseObs.then((value) {
      isLoading5(false);
      update();
      if (value.status == 200) {
        Get.snackbar('Alert', "Data Added SuccessFully",
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.green);
        getAllDiseaseCall("");
        Get.offAll(diseaseListScreem());
      } else {
        Get.snackbar('Alert', value.message.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
      }
    });
  }

  void editDiseaseCall(
      String diseaseID,
      String diseaseName,
      String remarks,
      String status,
      String createdBy,
      // String createdDate,
      ) {
    isLoading5(true);
    addDiseaseObs = APICall().editDiseaseEntryResponse(diseaseID, diseaseName, remarks, status, createdBy
        //createdDate
    );

    addDiseaseObs.then((value) {
      isLoading5(false);
      update();
      if (value.status == 200) {
        Get.snackbar('Alert', "Data Updated SuccessFully",
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.green);
        getAllDiseaseCall("");
        Get.offAll(diseaseListScreem());
      } else {
        Get.snackbar('Alert', value.message.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
      }
    });
  }

  void viewDiseaseCall(
      String DiseaseID,
      ) {
    isLoading1(true);
    viewDiseaseObs = APICall().viewDiseaseResponse(DiseaseID);
    viewDiseaseObs.then((value) {
      viewDiseaseList.add(value);

      isLoading1(false);
      update();
      if (value.status == 200) {

        diseaseNameController.text = value.data![0].diseaseName.toString();
        remarksController.text = value.data![0].remarks.toString();
      } else {
        Get.snackbar('Alert', AppStrings.NOT_DATA.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
      }
    });
  }





  getAllDiseaseCall(String SearchKeyword) async {
    isLoading6(true);
    getAllDiseaseObs = APICall().getAllDiseaseResponse(SearchKeyword);
    getAllDiseaseObs.then((value) {
      getAllDiseaseList.clear();
      if (value.data != null) {
        getAllDiseaseList.addAll(value.data!.map((data) => GetAllDiseaseModel(data: [data])));
      }
      isLoading6(false);
      update();
    });
  }

  deleteDiseaseCAll(String diseaseID) async {
    isLoading6(true);
    try {
      deleteDiseaseObs = APICall().deleteDiseaseResponse(diseaseID);
      deleteDiseaseObs.then((value) {
        deleteDiseaseList.clear();
        isLoading6(false);
        update();

        // if (value.status.toString() == "200") {
        //   print("Disease deleted Successfully");
        //    Get.offAll(diseaseListScreem());
        //   Get.snackbar('Alert', "Disease deleted Successfully",
        //       colorText: AppColors.white, backgroundColor: Colors.green);
        // }
        //
        // else {
        //   print("Error: Unknown response");
        //   Get.snackbar("Error", "Failed to delete Disease",
        //       colorText: AppColors.white, backgroundColor: Colors.orange);
        // }
        final status = value.status.toString();

        if (status == "200") {
          print("Disease deleted Successfully");

          Get.offAll(diseaseListScreem());
          Get.snackbar(
            'Success',
            "Disease deleted successfully",
            colorText: AppColors.white,
            backgroundColor: Colors.green,
          );
        }
        else if (status == "201") {
          print("Error: Disease has follow-up, cannot delete");

          Get.snackbar(
            "Cannot Delete",
            "This Disease use in Lead and Patient Treatment",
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
      print("Exception in deleteDiseaseCAll: $e");
      Get.snackbar("Error", "Failed to delete Disease",
          colorText: AppColors.white, backgroundColor: Colors.red);
    }
  }

}