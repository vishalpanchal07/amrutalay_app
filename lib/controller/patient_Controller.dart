import 'package:amrutalay/model/add_Patient_Model.dart';
import 'package:amrutalay/model/getAllPatient_Model.dart';
import 'package:amrutalay/model/getPatientByID_Model.dart';
import 'package:amrutalay/ui/patient/patientList_Screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../common/app_string.dart';
import '../model/city_list_model.dart';
import '../model/deletePatient_Model.dart';
import '../model/state_list_model.dart';

class PatientController extends GetxController {
  TextEditingController patientNameController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController uniqueIdController = TextEditingController();

  RxList<StateListModel> stateList = <StateListModel>[].obs;
  late Future<StateListModel> stateListObs;

  RxList<CityListModel> cityList = <CityListModel>[].obs;
  late Future<CityListModel> cityListObs;
  RxList<GetAllPatientModel> getAllPatientList = <GetAllPatientModel>[].obs;
  late Future<GetAllPatientModel> getAllPatientListObs;
  RxList<DeletePatientModel> deletePatientList = <DeletePatientModel>[].obs;
  late Future<DeletePatientModel> deletePatientListObs;
  RxList<GetPatientByIDModel> getPatientByIDList = <GetPatientByIDModel>[].obs;
  late Future<GetPatientByIDModel> getPatientByIDListObs;
  RxList<AddPatientModel> addPatient = <AddPatientModel>[].obs;
  late Future<AddPatientModel> addPatientObs;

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

  final List<String> genderModeList = ["Male", "Female", "Other"];
  String genderStatusId = "1";

  RxString genderStatus = "Male".obs;
  final Map<String, String> genderModeMap = {
    "Male": "1",
    "Female": "2",
    "Other": "3",
  };
  void getCityListData(String StateID) async {
    isLoading3(true);

    cityListObs = APICall().getCityListResponse(StateID);
    cityListObs.then((value) {
      if (value.data != null) {
        cityList.clear();
        cityList.addAll(value.data!.map((data) => CityListModel(data: [data])));
      }
      isLoading3(false);
      update();
    });
  }

  void getStateListData() async {
    isLoading2(true);

    stateListObs = APICall().getStateListResponse();
    stateListObs.then((value) {
      if (value.data != null) {
        stateList.clear();
        stateList.addAll(
          value.data!.map((data) => StateListModel(data: [data])),
        );
      }
      isLoading2(false);
      update();
    });
  }

  void addPatientCall(
    String patientID,
    String patientName,
    String mobileNo,
    String email,
    String cityID,
    String stateID,
    String gender,
    String status,
    String createdBy,
    String from,
    // String createdDate,
  ) {
    isLoading5(true);
    addPatientObs = APICall().addPatientEntryResponse(
      patientID,
      patientName,
      mobileNo,
      email,
      cityID,
      stateID,
      gender,
      status,
      createdBy,
    );
    addPatientObs.then((value) {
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
        getAllPatientCall("");
        Get.offAll(patientListScreen());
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

  void editPatientCall(
      String patientID,
      String patientName,
      String mobileNo,
      String email,
      String cityID,
      String stateID,
      String gender,
      String status,
      String createdBy,
      String from,
  ) {
    isLoading5(true);
    addPatientObs = APICall().editPatientEntryResponse(patientID, patientName, mobileNo, email,cityID, stateID, gender, status, createdBy);

    addPatientObs.then((value) {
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
        getAllPatientCall("");
        Get.offAll(patientListScreen());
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

  // void viewPatientCall(String PatientID) {
  //   isLoading1(true);
  //   getPatientByIDListObs = APICall().viewPatientResponse(PatientID);
  //   getPatientByIDListObs.then((value) {
  //     getPatientByIDList.add(value);
  //
  //     isLoading1(false);
  //     update();
  //     if (value.status == 200) {
  //       getStateListData();
  //       getCityListData(selectedStateID.value);
  //       uniqueIdController.text = value.data![0].uniquePatientId.toString();
  //       patientNameController.text = value.data![0].patientName.toString();
  //       mobileNoController.text = value.data![0].mobileNo.toString();
  //       emailController.text = value.data![0].email.toString();
  //       selectedState.value = value.data![0].stateName.toString();
  //       selectedStateID.value = value.data![0].stateID.toString();
  //       selectedCity.value = value.data![0].cityName.toString();
  //       selectedCityID.value = value.data![0].cityID.toString();
  //       // genderStatus.value = value.data![0].gender.toString();
  //       // genderStatusId = genderModeMap[genderStatus.value]!;
  //       print("Selected paymentStatus: ${genderStatus.value}");
  //       print("Selected paymentStatusId: ${genderStatusId}");
  //       final genderApi = value.data![0].gender.toString().trim().toLowerCase();
  //
  //       if (genderApi == "1" || genderApi == "male") {
  //         genderStatus.value = "Male";
  //         genderStatusId = "1";
  //       }
  //       else if (genderApi == "2" || genderApi == "female") {
  //         genderStatus.value = "Female";
  //         genderStatusId = "2";
  //       }
  //       else if (genderApi == "3" || genderApi == "other") {
  //         genderStatus.value = "Other";
  //         genderStatusId = "3";
  //       }
  //       else {
  //         genderStatus.value = "Male";
  //         genderStatusId = "1";
  //       }
  //     } else {
  //       Get.snackbar(
  //         'Alert',
  //         AppStrings.NOT_DATA.toString(),
  //         mainButton: TextButton(
  //           onPressed: () {
  //             Get.back();
  //           },
  //           child: Text(
  //             'Close',
  //             style: TextStyle(
  //               color: AppColors.white,
  //               fontWeight: FontWeight.bold,
  //             ),
  //           ),
  //         ),
  //         icon: Icon(Icons.notification_add, color: AppColors.white),
  //         colorText: AppColors.white,
  //         backgroundColor: Colors.red,
  //       );
  //     }
  //   });
  // }
  void viewPatientCall(String patientId) async {
    isLoading1(true);
    update();

    try {
      final response = await APICall().viewPatientResponse(patientId);

      getPatientByIDList.add(response);

      if (response.status == 200 && response.data != null && response.data!.isNotEmpty) {
        final patient = response.data![0];

        // Fill text controllers
        uniqueIdController.text = patient.uniquePatientId ?? "";
        patientNameController.text = patient.patientName ?? "";
        mobileNoController.text = patient.mobileNo ?? "";
        emailController.text = patient.email ?? "";

        // Gender handling
        final genderApi = patient.gender.toString();
        if (genderApi == "1" || genderApi == "male") {
          genderStatus.value = "Male";
          genderStatusId = "1";
        } else if (genderApi == "2" || genderApi == "female") {
          genderStatus.value = "Female";
          genderStatusId = "2";
        } else if (genderApi == "3" || genderApi == "other") {
          genderStatus.value = "Other";
          genderStatusId = "3";
        } else {
          genderStatus.value = "Male";
          genderStatusId = "1";
        }

        // ----- STATE & CITY (THIS IS THE IMPORTANT PART) -----
        final stateId = patient.stateID?.toString(); // can be null

        // Always set the displayed values (even if null → show empty)
        selectedState.value = patient.stateName ?? "";
        selectedCity.value = patient.cityName ?? "";
        selectedStateID.value = stateId ?? "";        // empty string when null
        selectedCityID.value = patient.cityID?.toString() ?? "";

        // Only fetch city list when we actually have a valid stateId
        if (stateId != null && stateId.isNotEmpty) {
           getCityListData(stateId); // make sure this function is awaitable
        } else {
          // Optional: clear city list when no state
          cityList.clear();
          update();
        }

        // Load state list (you probably want it always)
         getStateListData();
      } else {
        Get.snackbar(
          'Alert',
          'No patient data found',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e, stack) {
      debugPrint("Error in viewPatientCall: $e\n$stack");
      Get.snackbar('Error', 'Something went wrong',
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading1(false);
      update();
    }
  }
  getAllPatientCall(String SearchKeyword) async {
    isLoading6(true);
    getAllPatientListObs = APICall().getAllPatientResponse(SearchKeyword);
    getAllPatientListObs.then((value) {
      getAllPatientList.clear();
      if (value.data != null) {
        getAllPatientList.addAll(
          value.data!.map((data) => GetAllPatientModel(data: [data])),
        );
      }
      isLoading6(false);
      update();
    });
  }

  deletePatientCAll(String patientID) async {
    isLoading6(true);
    try {
      deletePatientListObs = APICall().deletePatientResponse(patientID);
      deletePatientListObs.then((value) {
        deletePatientList.clear();
        isLoading6(false);
        update();

        if (value.status.toString() == "200") {
          print("Patient deleted Successfully");
          Get.offAll(patientListScreen());
          Get.snackbar(
            'Alert',
            "Patient deleted Successfully",
            colorText: AppColors.white,
            backgroundColor: Colors.green,
          );
        } else {
          print("Error: Unknown response");
          Get.snackbar(
            "Error",
            "Failed to delete Patient",
            colorText: AppColors.white,
            backgroundColor: Colors.orange,
          );
        }
      });
    } catch (e) {
      isLoading6(false);
      print("Exception in deletePatientCAll: $e");
      Get.snackbar(
        "Error",
        "Failed to delete Patient",
        colorText: AppColors.white,
        backgroundColor: Colors.red,
      );
    }
  }
}
