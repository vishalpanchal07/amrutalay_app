import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../common/app_string.dart';
import '../model/add_customer_model.dart';
import '../model/city_list_model.dart';
import '../model/customerDropdown_Model.dart';
import '../model/customerLocation_Model.dart';
import '../model/customer_list_model.dart';
import '../model/state_list_model.dart';
import '../model/view_customer_list_model.dart';
import '../ui/customer/customer_list_screen.dart';

class CustomerController extends GetxController {
  TextEditingController companyNameController = TextEditingController();
  TextEditingController gstNoController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController creditDaysController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController bitController = TextEditingController();

  RxList<StateListModel> stateList = <StateListModel>[].obs;
  late Future<StateListModel> stateListObs;

  RxList<CityListModel> cityList = <CityListModel>[].obs;
  late Future<CityListModel> cityListObs;

  RxList<ViewCustomerListModel> viewCustomerList =
      <ViewCustomerListModel>[].obs;
  late Future<ViewCustomerListModel> viewCustomerObs;

  RxList<CustomerListModel> customerListModel = <CustomerListModel>[].obs;
  late Future<CustomerListModel> customerListObs;

  RxList<CustomerDropdownModel> customerDropdownList = <CustomerDropdownModel>[].obs;
  late Future<CustomerDropdownModel> customerDropdownObs;

  RxString selectedState = "Select State".obs;
  RxString selectedStateID = "".obs;

  RxString selectedCity = "Select City".obs;
  RxString selectedCityID = "".obs;

  late Future<AddCustomerModel> addCustomerModelObs;

  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var isLoading2 = false.obs;
  var isLoading3 = false.obs;
  var isLoading5 = false.obs;
  var isLoading6 = false.obs;
  var isLoading7 = false.obs;
  var hasData = false.obs;

  Rx<CustomerLocationModel?> customerGoogleMapsModel = Rx<CustomerLocationModel?>(null); // Use Rx<GoogleMapsModel?>

  void customerCurrentLocationCall(String userID) {
    isLoading7.value = true;
    APICall().googleCustomerLocationResponse(userID).then((value) {
      customerGoogleMapsModel.value = value;
      isLoading7.value = false;
      update();
    }).catchError((error) {
      isLoading7.value = false;
      print("API Error: $error");
    });
  }

  void addCustomerCall(
      String CompanyName,
      String GSTNo,
      String Address,
      String StateID,
      String CityID,
      String Mobile,
      String Email,
      String CreditDays,
      String PinCode,
      String Bit,
      ) {
    isLoading5(true);
    addCustomerModelObs = APICall().addCustomerResponse(CompanyName, GSTNo,
        Address, StateID, CityID, Mobile, Email, CreditDays, PinCode,Bit);

    addCustomerModelObs.then((value) {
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
        getCustomerListData("");
        Get.offAll(CustomerListScreen());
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

  void editCustomerCall(
      String CompanyID,
      String CompanyName,
      String GSTNo,
      String Address,
      String StateID,
      String CityID,
      String Mobile,
      String Email,
      String CreditDays,
      String PinCode,
      String Bit,

      ) {
    isLoading5(true);
    addCustomerModelObs = APICall().editCustomerResponse(CompanyID, CompanyName,
        GSTNo, Address, StateID, CityID, Mobile, Email, CreditDays,PinCode,Bit);

    addCustomerModelObs.then((value) {
      isLoading5(false);
      update();
      if (value.status.toString() == '200') {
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
        getCustomerListData("");
         Get.offAll(CustomerListScreen());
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

  void viewCustomerCall(
    String CompanyID,
  ) {
    isLoading1(true);
    viewCustomerObs = APICall().viewCustomerListResponse(
      CompanyID,
    );
    viewCustomerObs.then((value) {
      viewCustomerList.add(value);

      isLoading1(false);
      update();
      if (value.status == 200) {
        gstNoController.text = value.data![0].gstNo.toString();
        companyNameController.text = value.data![0].customerName.toString();
        addressController.text = value.data![0].billingAddress.toString();

        selectedState.value = value.data![0].stateName.toString();
        selectedStateID.value = value.data![0].stateID.toString();

        selectedCity.value = value.data![0].cityName.toString();
        selectedCityID.value = value.data![0].cityID.toString();

        getCityListData(
            selectedStateID.toString());


        mobileNoController.text = value.data![0].whatsAppNo.toString();
        emailController.text = value.data![0].emailID.toString();
        creditDaysController.text = value.data![0].creditDays.toString();
        pinCodeController.text = value.data![0].pinCode.toString();
        bitController.text = value.data![0].bit.toString();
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

  getCustomerListData(String CompanyName) async {
    isLoading(true);

    customerListObs = APICall().customerListResponse(CompanyName);
    customerListObs.then((value) {
      customerListModel.clear();
      if (value.data != null) {
        customerListModel
            .addAll(value.data!.map((data) => CustomerListModel(data: [data])));
      }
        // update();
      // if (value.status == 200) {
      //   Get.snackbar('Alert', "Data Get SuccessFully",
      //       mainButton: TextButton(
      //         onPressed: () {
      //           Get.back();
      //         },
      //         child: Text(
      //           'Close',
      //           style: TextStyle(
      //               color: AppColors.white, fontWeight: FontWeight.bold),
      //         ),
      //       ),
      //       icon: Icon(Icons.notification_add, color: AppColors.white),
      //       colorText: AppColors.white,
      //       backgroundColor: Colors.green);
      //   getCustomerListData("");
      //   Get.offAll(CustomerListScreen());
      // } else {
      //   Get.snackbar('Alert', value.message.toString(),
      //       mainButton: TextButton(
      //         onPressed: () {
      //           Get.back();
      //         },
      //         child: Text(
      //           'Close',
      //           style: TextStyle(
      //               color: AppColors.white, fontWeight: FontWeight.bold),
      //         ),
      //       ),
      //       icon: Icon(Icons.notification_add, color: AppColors.white),
      //       colorText: AppColors.white,
      //       backgroundColor: Colors.red);
      // }
      if (value.data!.isEmpty) {
        hasData(false);
        isLoading(false);
      } else {
        hasData(true);
        isLoading(false);
      }

      update();
    });
  }

  getCustomerDrpDownData() async {
    isLoading6(true);

    customerDropdownObs = APICall().customerDropdownResponse();
    customerDropdownObs.then((value) {
      customerDropdownList.clear();
      if (value.data != null) {
        customerDropdownList
            .addAll(value.data!.map((data) => CustomerDropdownModel(data: [data])));
      }

      if (value.data!.isEmpty) {
        hasData(false);
        isLoading6(false);
      } else {
        hasData(true);
        isLoading6(false);
      }

      update();
    });
  }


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
        stateList
            .addAll(value.data!.map((data) => StateListModel(data: [data])));
      }
      isLoading2(false);
      update();
    });
  }
}
