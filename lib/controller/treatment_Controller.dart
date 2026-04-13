import 'dart:convert';
import 'dart:io';

import 'package:amrutalay/model/addPatientTreatment_Model.dart';
import 'package:amrutalay/model/city_list_model.dart';
import 'package:amrutalay/model/getAllMobileNo_Model.dart';
import 'package:amrutalay/model/getAllPatientDropdown_Model.dart';
import 'package:amrutalay/model/getAllPatientTreatment_Model.dart';
import 'package:amrutalay/model/getAllTerms_Model.dart';
import 'package:amrutalay/model/getAllTreatment_Model.dart';
import 'package:amrutalay/model/getLeadData_Model.dart';
import 'package:amrutalay/model/getPatientTreatmentByID_Model.dart';
import 'package:amrutalay/model/patientTreatmentimgUpload_Model.dart';
import 'package:amrutalay/model/treatmentChild_Model.dart';
import 'package:amrutalay/ui/treatment/treatmentList_Screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../common/app_string.dart';
import '../model/deletePatientTreatment_Model.dart';

class TreatmentController extends GetxController {
  TextEditingController uniquePatientIdController = TextEditingController();
  TextEditingController patientNameController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController visitDateController = TextEditingController();
  TextEditingController dateofBirthController = TextEditingController();
  TextEditingController alternateMobileNoController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController centreNameController = TextEditingController();
  TextEditingController nextRememberDateController = TextEditingController();
  TextEditingController durationController = TextEditingController();
  TextEditingController diseaseController = TextEditingController();
  TextEditingController diseaseIdController = TextEditingController();
  TextEditingController remarksController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController cityController = TextEditingController();

  RxList<GetAllTermsModel> getAllTermsList = <GetAllTermsModel>[].obs;
  late Future<GetAllTermsModel> getAllTermsListObs;

  RxList<GetAllTreatmentModel> getAllTreatmentList =
      <GetAllTreatmentModel>[].obs;
  late Future<GetAllTreatmentModel> getAllTreatmentListObs;

  RxList<GetAllPatientTreatmentModel> getAllPatientTreatmentList =
      <GetAllPatientTreatmentModel>[].obs;
  late Future<GetAllPatientTreatmentModel> getAllPatientTreatmentListObs;

  RxList<AddPatientTreatmentModel> addPatientTreatmentList =
      <AddPatientTreatmentModel>[].obs;
  late Future<AddPatientTreatmentModel> addPatientTreatmentListObs;

  RxList<DeletePatientTreatmentModel> deletePatientTreatmentList =
      <DeletePatientTreatmentModel>[].obs;
  late Future<DeletePatientTreatmentModel> deletePatientTreatmentListObs;

  RxList<GetPatientTreatmentByIDModel> getPatientTreatmentByIDList =
      <GetPatientTreatmentByIDModel>[].obs;

  late Future<GetPatientTreatmentByIDModel> getPatientTreatmentByIDListObs;

 RxList<PatientTreatmentImgUploadModel> patientTreatmentImgUploadList =
      <PatientTreatmentImgUploadModel>[].obs;

  late Future<PatientTreatmentImgUploadModel> patientTreatmentImgUploadListObs;

RxList<GetAllMobileNoModel> getAllMobileNoList = <GetAllMobileNoModel>[].obs;
  late Future<GetAllMobileNoModel> getAllMobileNoListObs;

RxList<GetAllPatientDropdownModel> getAllPatientDropdownList = <GetAllPatientDropdownModel>[].obs;
  late Future<GetAllPatientDropdownModel> getAllPatientDropdownListObs;

RxList<GetLeadDataModel> getLeadDataList = <GetLeadDataModel>[].obs;
  late Future<GetLeadDataModel> getLeadDataListObs;

RxList<CityListModel> cityList = <CityListModel>[].obs;
  late Future<CityListModel> cityListObs;



  RxList<TreatmentChildModel> treatmentChildList = <TreatmentChildModel>[].obs;
  var treatmentChildSavedList = <Map<String, dynamic>>[].obs;
  // For edit mode
  var isEditMode = false.obs;
  var editSrNo = "".obs;
  RxString selectedState = "Select State".obs;
  RxString selectedStateID = "".obs;
  RxString selectedDiseaseID = "".obs;

  RxString selectedCity = "Select City".obs;
  String selectedCityID = "";

  RxString selectedTerms = "Select Terms".obs;
  RxString selectedTermsID = "".obs;

  RxString selectedTreatment = "Select Treatment".obs;
  RxString selectedTreatmentID = "".obs;
  RxString selectedPatient = "Select Patient".obs;
  RxString selectedPatientID = "".obs;
  RxString selectedMobileNo = "Select Mobile No".obs;
  LeadData? selectedLeadData;

  var patientList = <LeadData>[].obs;
  var mobileList = <LeadData>[].obs;

  void setLeadData(GetLeadDataModel model) {
    patientList.value = model.data ?? [];
    mobileList.value = model.data ?? [];
  }
  // void fillPatientDetails(LeadData data) {
  //   selectedLeadData = data;
  //
  //   selectedPatient.value = data.patientName ?? "";
  //   mobileNoController.text = data.mobileNo ?? "";
  //   emailController.text = data.email ?? "";
  //   dateofBirthController.text = data.dateofBirth ?? "";
  //   selectedCity.value = data.city ?? "";
  //   selectedCityID.value = data.cityID?.toString() ?? "";
  //
  //   update();
  // }

  var isLoading0 = false.obs;
  var isLoading1 = false.obs;
  var isLoading2 = false.obs;
  var isLoading3 = false.obs;
  var isLoading4 = false.obs;
  var isLoading5 = false.obs;
  var isLoading6 = false.obs;
  var isLoading7 = false.obs;
  var isLoading8 = false.obs;
  var isLoading9 = false.obs;
  var isLoading10 = false.obs;
  // File? selectedFile;
  // String image = "";
  RxString image = "".obs;     // For URL from API
  File? selectedFile;          // For locally picked file

  final List<String> genderModeList = ["Male", "Female", "Other"];
  String genderStatusId = "";

  RxString genderStatus = "".obs;
  final Map<String, String> genderModeMap = {
    "Male": "1",
    "Female": "2",
    "Other": "3",
  };


  void addTreatmentChild({
    required String treatmentID,
    required String treatmentName,
    required String termsID,
    required String termsName,
    required String remarks,
    required String diseaseName,
    required String duration,
    required String reminderDate,
    required File? fileUpload,
  }) {
    int newSrNo = treatmentChildList.length + 1;

    // UI list
    treatmentChildList.add(
      TreatmentChildModel(
        CoSrno: newSrNo.toString(),
        DiseaseName: diseaseName,
        TreatmentName: treatmentName,
        TreatmentID: treatmentID,
        TermsName: termsName,
        TermsID: termsID,
        Duration: duration,
        ReminderDate: reminderDate,
        Remarks: remarks,
        FileUpload: fileUpload, // <-- FILE STORED HERE
      ),
    );

    // IMPORTANT: Add same item into saved list
    treatmentChildSavedList.add({
      "CoSrno": newSrNo.toString(),
      "DiseaseName": diseaseName,
      "TreatmentName": treatmentName,
      "TreatmentID": treatmentID,
      "TermsName": termsName,
      "TermsID": termsID,
      "Duration": duration,
      "ReminderDate": reminderDate,
      "Remarks": remarks,
      "FileUpload": fileUpload?.path ?? "",
      // <-- FILE STORED HERE TOO (not String)
    });

    update();
  }


  void editTreatmentChild({
    required String coSrno,
    required String treatmentID,
    required String treatmentName,
    required String termsID,
    required String termsName,
    required String remarks,
    required String diseaseName,
    required String duration,
    required String reminderDate,
    required File? fileUpload,
  }) {
    int index = treatmentChildList.indexWhere((c) => c.CoSrno == coSrno);

    dynamic fileValue = fileUpload;

    if (fileUpload == null && image.isNotEmpty) {
      fileValue = image.value;  // URL
    }

    treatmentChildList[index] = TreatmentChildModel(
      CoSrno: coSrno,
      TreatmentID: treatmentID,
      TreatmentName: treatmentName,
      TermsID: termsID,
      TermsName: termsName,
      Remarks: remarks,
      DiseaseName: diseaseName,
      Duration: duration,
      ReminderDate: reminderDate,
      FileUpload: fileValue,
    );

    treatmentChildSavedList[index] = {
      "CoSrno": coSrno,
      "TreatmentID": treatmentID,
      "TreatmentName": treatmentName,
      "TermsID": termsID,
      "TermsName": termsName,
      "Remarks": remarks,
      "DiseaseName": diseaseName,
      "Duration": duration,
      "ReminderDate": reminderDate,
      "FileUpload": fileUpload?.path ?? (image.value),
    };

    update();
  }


  void deleteTreatmentChild(String srNo) {
    int index = treatmentChildList.indexWhere((e) => e.CoSrno == srNo);

    if (index != -1) {
      treatmentChildList.removeAt(index);
      treatmentChildSavedList.removeAt(index);
    }

    // Re-arrange SrNo after delete
    for (int i = 0; i < treatmentChildList.length; i++) {
      treatmentChildList[i].CoSrno = (i + 1).toString();
      treatmentChildSavedList[i]["CoSrno"] = (i + 1).toString();
    }

    update();
  }


  void addTreatmentCall(
    String treatID,
    String patientName,
    String email,
    String mobileNo,
    String cityID,
    String gender,
    String age,
    String visitDate,
    String createdBy,
    String city,
    String dateofBirth,
    String uniquePatientId,
    String patientID,
    List<Map<String, dynamic>> treatmentChilds,
    String from,
    // String createdDate,
  ) {
    isLoading5(true);
    addPatientTreatmentListObs = APICall().addTreatmentResponse(
      treatID,
      patientName,
      email,
      mobileNo,
      cityID,
      gender,
      age,
      visitDate,
      createdBy,
      city,
      dateofBirth,
      uniquePatientId,
      patientID,
      treatmentChilds,
    );
    addPatientTreatmentListObs.then((value) {
      isLoading5(false);
      update();
      if (value.status == 200) {
         uploadImagesAfterAdd(value.data!.first.childIDs);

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
        getAllPatientTreatmentCall("","");

         Get.offAll(treatmentListScreen());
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

  void editTreatmentCall(
    String treatID,
    String patientName,
    String email,
    String mobileNo,
    String cityID,
    String gender,
    String age,
    String visitDate,
    String createdBy,
    String city,
    String dateofBirth,
    String uniquePatientId,
    String patientID,
    List<Map<String, dynamic>> treatmentChilds,
    String from,
  ) {
    isLoading5(true);
    addPatientTreatmentListObs = APICall().editTreatmentResponse(
      treatID,
      patientName,
      email,
      mobileNo,
      cityID,
      gender,
      age,
      visitDate,
      createdBy,
      city,
      dateofBirth,
      uniquePatientId,
      patientID,
      treatmentChilds,
    );
    addPatientTreatmentListObs.then((value) {
      isLoading5(false);
      update();
      if (value.status == 200) {

        // if (value.data != null && value.data!.isNotEmpty) {
        //   var childIdsRaw = value.data!.first.childIDs?.toString() ?? "[]";
        //
        //   var childList = jsonDecode(childIdsRaw);
        //
        //   for (var child in childList) {
        //     final srNo = child["SrNo"].toString();
        //     final childId = child["ChildID"].toString();
        //
        //     int index = treatmentChildSavedList
        //         .indexWhere((e) => e["CoSrno"].toString() == srNo);
        //
        //     if (index != -1) {
        //       treatmentChildSavedList[index]["ChildID"] = childId;
        //     }
        //   }
        // }
        dynamic raw = value.data!.first.childIDs;

        List childList = [];

        if (raw is String) {
          childList = jsonDecode(raw);
        }
        else if (raw is List) {
          childList = raw.map((e) {
            if (e is ChildIDs) {
              return {
                "ChildID": e.childID.toString(),
                "SrNo": e.srNo.toString(),
              };
            }
            return e;
          }).toList();
        }
        else {
          childList = [];
        }

        // 👇 UPDATE LOCAL LIST
        for (var child in childList) {
          final srNo = child["SrNo"].toString();
          final childId = child["ChildID"].toString();

          int index = treatmentChildSavedList.indexWhere(
                (e) => e["CoSrno"].toString() == srNo,
          );

          if (index != -1) {
            treatmentChildSavedList[index]["ChildID"] = childId;
          }
        }


        uploadImagesAfterEdit();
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
        getAllPatientTreatmentCall("","");
        Get.offAll(treatmentListScreen());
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
  void uploadImagesAfterAdd(List<ChildIDs>? childList) async {
    if (childList == null) return;

    for (var child in childList) {
      int srNo = child.srNo!;

      // Get the file from your local list where SR No is same
      File? file = treatmentChildList
          .firstWhere((e) => e.CoSrno == srNo.toString())
          .FileUpload;

      if (file != null) {
        // call API for image upload
         treatmentImageCall(file, child.childID.toString());
      }
    }
  }
  String cleanFileUrl(String url) {
    if (url.contains("http") && url.split("http").length > 2) {
      // URL duplicated, keep only last proper URL
      int lastHttp = url.lastIndexOf("http");
      return url.substring(lastHttp);
    }
    return url;
  }

  void editTreatmentChildSetup(TreatmentChildModel child) {
    isEditMode(true);
    editSrNo.value = child.CoSrno!;

    diseaseController.text = child.DiseaseName!;
    durationController.text = child.Duration!;
    nextRememberDateController.text = child.ReminderDate!;

    // THIS IS THE FIX:
    if (child.FileUpload is File) {
      selectedFile = child.FileUpload; // local edited file
      image.value = ""; // clear URL
    } else if (child.FileUpload is String) {
      image = child.FileUpload; // URL from API
      selectedFile = null;
    }
  }

  void uploadImagesAfterEdit() async {
    for (var child in treatmentChildSavedList) {
      String filePath = child["FileUpload"] ?? "";

      // Only upload if file path exists and file is real
      if (filePath.isNotEmpty && File(filePath).existsSync()) {
        File file = File(filePath);
        String childId = child["ChildID"].toString();

         treatmentImageCall(file, childId);
      }
    }
  }



  void viewPatientTreatmentCall(String TreatID) {
    isLoading1(true);
    getPatientTreatmentByIDListObs = APICall().viewTreatmentResponse(TreatID);
    getPatientTreatmentByIDListObs.then((value) {
      getPatientTreatmentByIDList.add(value);
      isLoading1(false);
      update();

      if (value.status == 200 && value.data != null && value.data!.isNotEmpty) {
        var treatmentData = value.data![0];

        // Call dropdown APIs first
        getCityDropDownCall();
        getAllTreatmentCall();
        getAllTermsCall();

        // Clear existing lists
        treatmentChildList.clear();
        treatmentChildSavedList.clear();

        // Set basic form fields
        patientNameController.text = treatmentData.patientName.toString();
        mobileNoController.text = treatmentData.mobileNo.toString();
        emailController.text = treatmentData.email.toString();
        dateofBirthController.text = treatmentData.dateofBirth.toString();
        ageController.text = treatmentData.age.toString();
        visitDateController.text = treatmentData.visitDate.toString();
        uniquePatientIdController.text = treatmentData.uniquePatientId.toString();

        // Set dropdown values
        selectedPatient.value = treatmentData.patientName.toString();
        selectedMobileNo.value = treatmentData.mobileNo.toString();
        selectedCityID = treatmentData.cityID.toString();
        selectedCity.value = treatmentData.cityName.toString();
        cityController.text = treatmentData.cityName.toString();

        // Set gender
        genderStatus.value = treatmentData.gender.toString();
        genderStatusId = genderModeMap[genderStatus.value] ?? "0";


        // Set status
        final statusApi = treatmentData.gender.toString().trim().toLowerCase();
        if (statusApi == "1" || statusApi == "male") {
          genderStatus.value = "Male";
          genderStatusId = "1";
        } else if (statusApi == "2" || statusApi == "female") {
          genderStatus.value = "Female";
          genderStatusId = "2";
        } else if (statusApi == "3" || statusApi == "other") {
          genderStatus.value = "Other";
          genderStatusId = "3";
        } else {
          genderStatus.value = "";
          genderStatusId = "";
        }

        // Populate treatment child list
        if (treatmentData.treatmentChilds != null) {
          int srNo = 1;
          for (var child in treatmentData.treatmentChilds!) {
            // Determine if FileUpload is a URL or file path
            // dynamic fileUploadData;
            // // String fileUploadString = child.fileUpload?.toString() ?? "";
            // String fileUploadString = cleanFileUrl(child.fileUpload?.toString() ?? "");
            //
            // if (fileUploadString.isNotEmpty) {
            //   // Check if it's a URL (starts with http:// or https://)
            //   if (fileUploadString.startsWith('http://') ||
            //       fileUploadString.startsWith('https://') ||
            //       fileUploadString.startsWith('data:image')) {
            //     // It's a URL or base64 string, keep as String
            //     fileUploadData = fileUploadString;
            //   } else {
            //     // It might be a file path, try to create File
            //     try {
            //       fileUploadData = File(fileUploadString);
            //     } catch (e) {
            //       // If can't create File, keep as String
            //       fileUploadData = fileUploadString;
            //     }
            //   }
            // }

            // Add to display list
            // Determine if FileUpload is a URL or a local edited file path
            dynamic fileUploadData;
            String fileUploadString = cleanFileUrl(child.fileUpload?.toString() ?? "");

// CASE 1: URL from API → keep as String
            if (fileUploadString.startsWith("http")) {
              fileUploadData = fileUploadString;
            }
// CASE 2: Local file created after editing → convert to File
            else if (File(fileUploadString).existsSync()) {
              fileUploadData = File(fileUploadString);
            }
// CASE 3: fallback if invalid
            else {
              fileUploadData = fileUploadString;
            }

            treatmentChildList.add(
              TreatmentChildModel(
                CoSrno: srNo.toString(),
                DiseaseName: child.diseaseName.toString(),
                // DiseaseID: child.diseaseID?.toString() ?? "",
                TreatmentName: child.treatmentName.toString(),
                TreatmentID: child.treatmentID.toString(),
                TermsName: child.termsName.toString(),
                TermsID: child.termsID.toString(),
                Duration: child.duration.toString(),
                ReminderDate: child.reminderDate.toString(),
                Remarks: child.remarks.toString(),
                FileUpload: fileUploadData, // Can be String or File
              ),
            );

            // Add to saved list
            treatmentChildSavedList.add({
              "CoSrno": srNo.toString(),
              "DiseaseName": child.diseaseName.toString(),
              // "DiseaseID": child.diseaseID?.toString() ?? "",
              "TreatmentName": child.treatmentName.toString(),
              "TreatmentID": child.treatmentID.toString(),
              "TermsName": child.termsName.toString(),
              "TermsID": child.termsID.toString(),
              "Duration": child.duration.toString(),
              "ReminderDate": child.reminderDate.toString(),
              "Remarks": child.remarks.toString(),
              "FileUpload": fileUploadString, // Always store as String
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
            onPressed: () => Get.back(),
            child: Text(
              'Close',
              style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
            ),
          ),
          icon: Icon(Icons.notification_add, color: AppColors.white),
          colorText: AppColors.white,
          backgroundColor: Colors.red,
        );
      }
    });
  }

  getAllPatientTreatmentCall(String SearchKeyword,String TreatmentTodayDate) async {
    isLoading6(true);
    getAllPatientTreatmentListObs = APICall().getAllPatientTreatmentResponse(SearchKeyword, TreatmentTodayDate);
    getAllPatientTreatmentListObs.then((value) {
      getAllPatientTreatmentList.clear();
      if (value.data != null) {
        getAllPatientTreatmentList.addAll(
          value.data!.map((data) => GetAllPatientTreatmentModel(data: [data])),
        );
      }
      isLoading6(false);
      update();
    });
  }

  getAllTreatmentCall() async {
    isLoading6(true);
    getAllTreatmentListObs = APICall().getAllTreatmentResponse();
    getAllTreatmentListObs.then((value) {
      getAllTreatmentList.clear();
      if (value.data != null) {
        getAllTreatmentList.addAll(
          value.data!.map((data) => GetAllTreatmentModel(data: [data])),
        );
      }
      isLoading6(false);
      update();
    });
  }
  getAllTermsCall() async {
    isLoading6(true);
    getAllTermsListObs = APICall().getAllTermsResponse();
    getAllTermsListObs.then((value) {
      getAllTermsList.clear();
      if (value.data != null) {
        getAllTermsList.addAll(
          value.data!.map((data) => GetAllTermsModel(data: [data])),
        );
      }
      isLoading6(false);
      update();
    });
  }

  getPatientDropDownCall() async {
    isLoading8(true);
    getAllPatientDropdownListObs = APICall().getAllPatientDropdownResponse();
    getAllPatientDropdownListObs.then((value) {
      getAllPatientDropdownList.clear();
      if (value.data != null) {
        getAllPatientDropdownList.addAll(
          value.data!.map((data) => GetAllPatientDropdownModel(data: [data])),
        );
      }
      isLoading8(false);
      update();
    });
  }
  getCityDropDownCall() async {
    isLoading0(true);
    cityListObs = APICall().getCityListForTreatmentResponse();
    cityListObs.then((value) {
      cityList.clear();
      if (value.data != null) {
        cityList.addAll(
          value.data!.map((data) => CityListModel(data: [data])),
        );
      }
      isLoading0(false);
      update();
    });
  }

  getMobileNoCall(String PatientName) async {
    isLoading9(true);
    getAllMobileNoListObs = APICall().getAllMobileNoResponse(PatientName);
    getAllMobileNoListObs.then((value) {
      getAllMobileNoList.clear();
      if (value.data != null) {
        getAllMobileNoList.addAll(
          value.data!.map((data) => GetAllMobileNoModel(data: [data])),
        );
      }
      isLoading9(false);
      update();
    });
  }
  getLeadDataCall(String MobileNo) async {
    isLoading10(true);
    getLeadDataListObs = APICall().getLeadDataResponse(MobileNo);
    getLeadDataListObs.then((value) {
      getLeadDataList.clear();
      if (value.data != null) {
        getLeadDataList.addAll(
          value.data!.map((data) => GetLeadDataModel(data: [data])),
        );
      }
      isLoading10(false);
      update();
    });
  }

  deletePatientTreatmentCAll(String treatID) async {
    isLoading6(true);
    try {
      deletePatientTreatmentListObs = APICall().deleteTreatmentResponse(treatID);
      deletePatientTreatmentListObs.then((value) {
        deletePatientTreatmentList.clear();
        isLoading6(false);
        update();

        if (value.status == 200) {
          print("PatientTreatment deleted Successfully");
          Get.offAll(treatmentListScreen());
          Get.snackbar(
            'Alert',
            "PatientTreatment deleted Successfully",
            colorText: AppColors.white,
            backgroundColor: Colors.green,
          );
        } else {
          print("Error: Unknown response");
          Get.snackbar(
            "Error",
            "Failed to delete PatientTreatment",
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
  void treatmentImageCall(
      File? data,String treatmentChildId
      ) {
    isLoading1(true);
    patientTreatmentImgUploadListObs = APICall().treatmentImage(data, treatmentChildId);
    patientTreatmentImgUploadListObs.then((value) {
      patientTreatmentImgUploadList.clear();

      patientTreatmentImgUploadList.add(value);
      isLoading1(false);
      update();
      if (value.status == 200) {
        // getUserProfileCall();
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
        Get.to(treatmentListScreen());
      } else if (value.status == 201) {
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
      } else {
        Get.snackbar('Alert', "something wrong",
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

  clearTreatment() {
    treatmentChildList.clear();
    treatmentChildSavedList.clear();

    patientNameController.clear();
    mobileNoController.clear();
    emailController.clear();
    selectedState.value = "Select State";
    selectedStateID.value = "";
    selectedCity.value = "Select City";
    selectedCityID = "";
    dateofBirthController.clear();
    alternateMobileNoController.clear();
    durationController.clear();
    centreNameController.clear();
    nextRememberDateController.clear();
    diseaseController.clear();
    diseaseIdController.clear();
    remarksController.clear();
    ageController.clear();
    cityController.clear();
    selectedPatient.value = "Select Patient";
    selectedPatientID.value = "";
    selectedMobileNo.value = "Select Mobile";
    update();
  }

  void calculateNextRememberDate() {
    String duration = durationController.text.trim();
    String visitDateText = visitDateController.text.trim();

    if (duration.isEmpty || visitDateText.isEmpty) return;

    // Convert visit date (dd-MM-yyyy) to DateTime
    DateTime visitDate = DateFormat("dd-MM-yyyy").parse(visitDateText);

    DateTime nextDate;

    if (duration.toLowerCase().contains("m")) {
      // ---- Duration in Months ----
      int months = int.tryParse(duration.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
      nextDate = DateTime(visitDate.year, visitDate.month + months, visitDate.day);
    } else {
      // ---- Duration in Days ----
      int days = int.tryParse(duration) ?? 0;
      nextDate = visitDate.add(Duration(days: days));
    }

    // Set in Controller
    nextRememberDateController.text =
        DateFormat("dd-MM-yyyy").format(nextDate);
  }

  // void onPatientNameSelected(String patientName) async {
  //   if (patientName.isEmpty) return;
  //
  //   selectedPatient.value = patientName;
  //
  //   await getMobileNoCall(patientName);
  //
  //   if (getAllMobileNoList.isNotEmpty) {
  //     String mobile = getAllMobileNoList.first.data![0].mobileNo ?? "";
  //
  //     if (mobile.isNotEmpty) {
  //       mobileNoController.text = mobile;
  //
  //        onMobileNoSelected(mobile);
  //     }
  //   }
  // }
  //
  // void onMobileNoSelected(String mobileNo) async {
  //   if (mobileNo.isEmpty) return;
  //
  //   mobileNoController.text = mobileNo;
  //
  //   await getLeadDataCall(mobileNo);
  //
  //   if (getLeadDataList.isNotEmpty &&
  //       getLeadDataList.first.data != null &&
  //       getLeadDataList.first.data!.isNotEmpty) {
  //
  //     LeadData data = getLeadDataList.first.data!.first;
  //
  //     fillPatientDetails(data);
  //
  //   } else {
  //     print("⚠ No patient details found for this mobile");
  //   }
  // }
  //
  // void fillPatientDetails(LeadData data) {
  //   patientNameController.text = data.patientName ?? "";
  //   selectedPatient.value = data.patientName ?? "";
  //
  //   mobileNoController.text = data.mobileNo ?? "";
  //   emailController.text = data.email ?? "";
  //   dateofBirthController.text = data.dateofBirth ?? "";
  //
  //   selectedCity.value = data.city ?? "";
  //   cityController.text = data.city ?? "";
  //
  //   selectedCityID.value = data.cityID?.toString() ?? "";
  //
  //   update();
  // }

  void onCitySelected(String city) {
    selectedCity.value = city;
    cityController.text = city;

    // FIND CITY ID FROM cityList
    var match = cityList.firstWhere(
          (e) => e.data!.first.cityName == city,
      // orElse: () => null,
    );

    if (match != null) {
      selectedCityID = match.data!.first.cityID.toString();
    }

    update();
  }

  fillPatientDetailsFromAPI() {
    if (getLeadDataList.isNotEmpty) {
      var data = getLeadDataList.first.data!.first;

      emailController.text = data.email ?? "";
      cityController.text = data.city ?? "";
      dateofBirthController.text = data.dateofBirth ?? "";
      selectedCityID = data.cityID?.toString() ?? "";
    }
  }

  // void onPatientSelected(String patientName) async {
  //   selectedPatient.value = patientName;
  //
  //   /// Load mobile list for this patient
  //   await getMobileNoCall(patientName);
  //
  //   /// Auto select first mobile
  //   if (getAllMobileNoList.isNotEmpty) {
  //     String mobile = getAllMobileNoList.first.data!.first.mobileNo!;
  //     onMobileSelected(mobile);
  //   }
  // }
  //
  // void onMobileSelected(String mobile) async {
  //   selectedMobileNo.value = mobile; // update immediately
  //
  //   isLoading10(true);
  //   var value = await APICall().getLeadDataResponse(mobile); // await API
  //
  //   getLeadDataList.clear();
  //   if (value.data != null && value.data!.isNotEmpty) {
  //     getLeadDataList.addAll(
  //       value.data!.map((data) => GetLeadDataModel(data: [data])),
  //     );
  //
  //     /// Fill patient data
  //     var lead = getLeadDataList.first.data!.first;
  //
  //     selectedPatient.value = lead.patientName ?? "";
  //     emailController.text = lead.email ?? "";
  //     cityController.text = lead.city ?? "";
  //     dateofBirthController.text = lead.dateofBirth ?? "";
  //     selectedCityID.value = lead.cityID?.toString() ?? "";
  //
  //     /// Auto visit date
  //     visitDateController.text =
  //         DateFormat('dd-MM-yyyy').format(DateTime.now());
  //
  //     /// Auto Age
  //     calculateAge();
  //   }
  //   isLoading10(false);
  // }


  // void loadInitialMobileList() async {
  //   // 1. Load all mobile numbers in ADD mode
  //   await getMobileNoCall(""); // pass empty string for all mobiles
  //
  //   // 2. Auto-select first mobile if available
  //   if (getAllMobileNoList.isNotEmpty) {
  //     selectedMobileNo.value = getAllMobileNoList.first.data!.first.mobileNo!;
  //      onMobileSelected(selectedMobileNo.value); // refresh details
  //   }
  // }
// Called when user selects a patient
// When user selects a patient
//   void onPatientSelected(String patientName) async {
//     // 1. Update patient dropdown immediately
//     selectedPatient.value = patientName;
//     selectedMobileNo.value = "Select Mobile No";
//     // 2. Fetch mobile numbers for this patient
//     await getMobileNoCall(patientName);
//     selectedMobileNo.value = "";
//     // 3. Update mobile dropdown
//     if (getAllMobileNoList.isNotEmpty) {
//       String firstMobile = getAllMobileNoList.first.data!.first.mobileNo!;
//       selectedMobileNo.value = firstMobile;
//
//       // 4. Load patient data for this mobile
//        onMobileSelected(firstMobile);
//     } else {
//       // No mobile available, clear fields
//       selectedMobileNo.value = "Select Mobile";
//       emailController.clear();
//       cityController.clear();
//       dateofBirthController.clear();
//       selectedCityID.value = "";
//       ageController.clear();
//     }
//   }
  void onPatientSelected(String patientName) async {
    // Set selected patient
    selectedPatient.value = patientName;

    // Reset fields
    selectedMobileNo.value = "Select Mobile";
    emailController.clear();
    cityController.clear();
    dateofBirthController.clear();
    selectedCityID = "";
    ageController.clear();

    // Load all mobile numbers of this patient
    await getMobileNoCall(patientName);

    // ❌ DO NOT auto select first mobile
    // User will manually choose mobile number
  }

// When user selects a mobile
  void onMobileSelected(String mobile) async {
    selectedMobileNo.value = mobile;

    isLoading10(true);
    var value = await APICall().getLeadDataResponse(mobile);

    getLeadDataList.clear();

    if (value.data != null && value.data!.isNotEmpty) {
      getLeadDataList.addAll(
        value.data!.map((data) => GetLeadDataModel(data: [data])),
      );

      var lead = getLeadDataList.first.data!.first;

      // Fill form fields
      selectedPatient.value = lead.patientName ?? "";
      emailController.text = lead.email ?? "";
      cityController.text = lead.city ?? "";
      dateofBirthController.text = lead.dateofBirth ?? "";
      selectedCityID = lead.cityID?.toString() ?? "";

      visitDateController.text =
          DateFormat('dd-MM-yyyy').format(DateTime.now());

      calculateAge();
    } else {
      emailController.clear();
      cityController.clear();
      dateofBirthController.clear();
      selectedCityID = "";
      ageController.clear();
    }

    isLoading10(false);
  }


  void loadInitialMobileList({bool autoSelect = true}) async {
    // 1. Load all mobile numbers in ADD mode
    await getMobileNoCall(""); // pass empty string for all mobiles

    if (autoSelect) {
      // 2. Auto-select first mobile if available
      if (getAllMobileNoList.isNotEmpty) {
        selectedMobileNo.value = getAllMobileNoList.first.data!.first.mobileNo!;
         onMobileSelected(selectedMobileNo.value); // refresh details
      }
    } else {
      // Do not select any mobile
      selectedMobileNo.value = "Select Mobile";
    }
  }


  calculateAge() {
    try {
      if (dateofBirthController.text.isEmpty ||
          visitDateController.text.isEmpty) {
        ageController.text = "";
        return;
      }

      // Convert dd-MM-yyyy → DateTime
      DateTime dob = DateFormat('dd-MM-yyyy').parse(dateofBirthController.text);
      DateTime visit = DateFormat('dd-MM-yyyy').parse(visitDateController.text);

      int age = visit.year - dob.year;

      // Adjust if visit date is before birthday
      if (visit.month < dob.month ||
          (visit.month == dob.month && visit.day < dob.day)) {
        age--;
      }

      ageController.text = age.toString();
    } catch (e) {
      print("Age Calculation Error: $e");
    }
  }


}
