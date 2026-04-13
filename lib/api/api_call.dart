import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:amrutalay/model/GgtLeadFollowUpById_Model.dart';
import 'package:amrutalay/model/addPatientTreatment_Model.dart';
import 'package:amrutalay/model/add_Disesase_Model.dart';
import 'package:amrutalay/model/add_LeadFollowUp_Model.dart';
import 'package:amrutalay/model/add_Lead_Model.dart';
import 'package:amrutalay/model/add_Patient_Model.dart';
import 'package:amrutalay/model/add_TreatmentFollowUps_Model.dart';
import 'package:amrutalay/model/deleteDisease_Model.dart';
import 'package:amrutalay/model/deleteLead_Model.dart';
import 'package:amrutalay/model/deletePatientTreatment_Model.dart';
import 'package:amrutalay/model/deletePatient_Model.dart';
import 'package:amrutalay/model/deleteTreatmentFollowUps_Model.dart';
import 'package:amrutalay/model/delete_LeadFollowUp_Model.dart';
import 'package:amrutalay/model/edit_Lead_Followup_Model.dart';
import 'package:amrutalay/model/getAllDisease_Model.dart';
import 'package:amrutalay/model/getAllLead_Model.dart';
import 'package:amrutalay/model/getAllMobileNo_Model.dart';
import 'package:amrutalay/model/getAllPatientDropdown_Model.dart';
import 'package:amrutalay/model/getAllPatientTreatment_Model.dart';
import 'package:amrutalay/model/getAllPatient_Model.dart';
import 'package:amrutalay/model/getAllTerms_Model.dart';
import 'package:amrutalay/model/getAllTreatmentFollowUps_Model.dart';
import 'package:amrutalay/model/getAllTreatment_Model.dart';
import 'package:amrutalay/model/getDiseaseByID_Model.dart';
import 'package:amrutalay/model/getLeadByID_Model.dart';
import 'package:amrutalay/model/getLeadData_Model.dart';
import 'package:amrutalay/model/getPatientByID_Model.dart';
import 'package:amrutalay/model/getPatientTreatmentByID_Model.dart';
import 'package:amrutalay/model/getTreatmentFollowUpsByID_Model.dart';
import 'package:amrutalay/model/getTreatmentFollowUpsData_Model.dart';
import 'package:amrutalay/model/leadFollowUp_Model.dart';
import 'package:amrutalay/model/patientTreatmentimgUpload_Model.dart';
import 'package:amrutalay/model/updateTreatmentFollowUps_Model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import '../common/app_colors.dart';
import '../common/app_string.dart';
import '../common/constant.dart';
import '../model/DistributorByUser_Model.dart';
import '../model/OrderbyDistributor_Model.dart';
import '../model/add_customer_model.dart';
import '../model/add_expense_image_model.dart';
import '../model/add_expense_model.dart';
import '../model/add_follow_up_model.dart';
import '../model/add_order_image_model.dart';
import '../model/add_order_model.dart';
import '../model/add_payment_Image_model.dart';
import '../model/add_payment_model.dart';
import '../model/add_visit_image_model.dart';
import '../model/add_visit_model.dart';
import '../model/attendance_model.dart';
import '../model/brand_master_list_model.dart';
import '../model/break_in_attedance_model.dart';
import '../model/cancle_order_model.dart';
import '../model/change_password_model.dart';
import '../model/city_list_model.dart';
import '../model/current_location_model.dart';
import '../model/current_month_dashboard_model.dart';
import '../model/customerDropdown_Model.dart';
import '../model/customerLocation_Model.dart';
import '../model/customer_list_model.dart';
import '../model/delete_expense_model.dart';
import '../model/distibutor_list_model.dart';
import '../model/edit_follow_up_model.dart';
import '../model/follow_up_list_model.dart';
import '../model/get_Bit_List_Model.dart';
import '../model/get_CompanyBy_BitList_Model.dart';
import '../model/get_expense_list_model.dart';
import '../model/get_expense_type_list_model.dart';
import '../model/get_order_list_model.dart';
import '../model/get_payment_model.dart';
import '../model/get_profile_model.dart';
import '../model/get_sales_model.dart';
import '../model/get_visit_list_model.dart';
import '../model/google_maps_model.dart';
import '../model/item_master_list_model.dart';
import '../model/login_model.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

import '../model/manager-along_person_model.dart';
import '../model/manager_employee_list_model.dart';
import '../model/previous_month_dashboard_model.dart';
import '../model/search_expense_model.dart';
import '../model/search_order_model.dart';
import '../model/search_payment_model.dart';
import '../model/search_sales_model.dart';
import '../model/search_visit_model.dart';
import '../model/state_list_model.dart';
import '../model/update_visit_model.dart';
import '../model/user_profile_image_model.dart';
import '../model/user_profile_model.dart';
import '../model/view_customer_list_model.dart';
import '../model/view_expense_model.dart';
import '../model/view_order_model.dart';
import '../model/view_payment_model.dart';
import '../model/visit_type_model.dart';

class APICall {
  TextEditingController DateController = TextEditingController();
  DateTime? Date;
  Future<AddUserProfileImageModel> userProfileImage(File? data) async {
    Uint8List? binaryImage = await data!.readAsBytes();

    try {
      var headers = {
        'Content-Type': 'image/jpg',
        'Accept': '*/*',
        'Content-Length': binaryImage.length.toString(),
        'Connection': 'keep-alive',
      };

      var response = await http.post(
          Uri.parse(
              "${Constant.PROFILE_IMAGE_UPLOAD}/${GetStorage().read('UserID')}"),
          headers: headers,
          body: binaryImage);

      print("data path + ${path.basename(data.path)}");

      final Map<String, dynamic> body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = AddUserProfileImageModel.fromJson(body);
        print("response + ${body}");
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddUserProfileImageModel.fromJson(body);
          return user;
        } else {
          throw Exception('Image fail');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<UserProfileModel> updateProfileResponse(
    String Name,
    String LastName,
    String MobileNo,
    String UserEmail,

    // String BirthDate,
    // String Address,
    // String Pincode,
  ) async {
    try {
      var response = await http.post(Uri.parse(Constant.EDIT_PROFILE),
          body: json.encode({
            'UserID': GetStorage().read('UserID'),
            'Name': Name,
            'LastName': LastName,
            'MobileNo': MobileNo,
            'UserEmail': UserEmail,
            // 'BirthDate': BirthDate,
            // 'Address': Address,
            // 'Pincode': Pincode,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("userProfiledResponse: ${response.body}");
        print("userProfiledResponse ---->: ${json.encode({
              'UserID': GetStorage().read('UserID'),
              'Name': Name,
              'LastName': LastName,
              'MobileNo': MobileNo,
              'UserEmail': UserEmail,
              // 'BirthDate': BirthDate,
              // 'Address': Address,
              // 'Pincode': Pincode,
            })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = UserProfileModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = UserProfileModel.fromJson(body);
          return user;
        } else {
          throw Exception('Profile not changed');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Profile not changed : $e');
    }
  }

  Future<GetProfileModel> getProfileResponse() async {
    try {
      var queryParams = {
        "UserID": GetStorage().read('UserID'),
      };
      var response = await http.get(
          Uri.parse(Constant.GET_PROFILE).replace(queryParameters: queryParams),
          // body: json.encode({
          //   'UserID': GetStorage().read('UserID'),
          // }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("userProfiledResponse: ${response.body}");
        print("userProfiledResponse: ${response}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetProfileModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetProfileModel.fromJson(body);
          return user;
        } else {
          throw Exception('Get Profile Data wrong');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Get Profile Data : $e');
    }
  }

  Future<AttendanceModel> attendanceResponse() async {
    try {
      var response = await http.post(Uri.parse(Constant.Attendance),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "Lat": GetStorage().read('lat'),
            "Long": GetStorage().read('long'),
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("AttendanceResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AttendanceModel.fromJson(body);

        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AttendanceModel.fromJson(body);
          return user;
        } else {
          throw Exception('Attendance Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Attendance Data : $e');
    }
  }

  Future<BreakInAttendanceModel> breakAttendanceResponse() async {
    try {
      var response = await http.post(Uri.parse(Constant.BreakAttendance),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "Lat": GetStorage().read('lat'),
            "Long": GetStorage().read('long'),
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("breakAttendanceResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = BreakInAttendanceModel.fromJson(body);

        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = BreakInAttendanceModel.fromJson(body);
          return user;
        } else {
          throw Exception('breakAttendanceResponse Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to breakAttendanceResponse Data : $e');
    }
  }

  Future<LoginModel> loginResponse(String UserName, String Password) async {
    try {
      var response = await http.post(Uri.parse(Constant.LOGIN),
          body: json.encode({
            "UserName": UserName, "Password": Password,
            // "DeviceType": Platform.isIOS ? '1' : '0',
            // "DeviceToken": GetStorage().read('fcm_token')
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("loginResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = LoginModel.fromJson(body);

        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = LoginModel.fromJson(body);
          return user;
        } else {
          throw Exception('User Not Login');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to login: $e');
    }
  }

  // Future<CurrentMonthDashboardModel> currentMonthDashboardResponse(
  //     String isCurrentMonth) async {
  //   try {
  //     var response = await http.post(Uri.parse(Constant.CurrentMonthDashboard),
  //         body: json.encode({
  //           "UserID": GetStorage().read('UserID'),
  //           "UserType": GetStorage().read('UserType'),
  //           "isCurrentMonth": isCurrentMonth,
  //         }),
  //         headers: {
  //           'Content-Type': 'application/json'
  //         }).timeout(const Duration(seconds: 10));
  //
  //     if (kDebugMode) {
  //       print("CurrentMonthDashboardResponse: ${response.body}");
  //       print("request_params: ${json.encode({
  //             "UserID": GetStorage().read('UserID'),
  //             "UserType": GetStorage().read('UserType'),
  //             "isCurrentMonth": isCurrentMonth,
  //           })}");
  //     }
  //     final body = json.decode(response.body);
  //     if (response.statusCode == 200) {
  //       var user = CurrentMonthDashboardModel.fromJson(body);
  //       return user;
  //     } else {
  //       if (body['error'] != null && body['error'].isNotEmpty) {
  //         var user = CurrentMonthDashboardModel.fromJson(body);
  //         return user;
  //       } else {
  //         throw Exception('CurrentMonthDashboard Data Fail ');
  //       }
  //     }
  //   } catch (e) {
  //     if (kDebugMode) {
  //       print("Error: $e");
  //     }
  //     throw Exception('Failed to CurrentMonthDashboard Data : $e');
  //   }
  // }
  Future<CurrentMonthDashboardModel> currentMonthDashboardResponse(
    //  String isCurrentMonth
      ) async {
    try {
      // Build query parameters
      final queryParams = {
        "UserID": GetStorage().read('UserID').toString(),
       // "UserType": GetStorage().read('UserType').toString(),
       // "isCurrentMonth": isCurrentMonth,
      };

      // Build full URL with query string
      final uri = Uri.parse(Constant.CurrentMonthDashboard)
          .replace(queryParameters: queryParams);

      // Perform GET request
      var response = await http.get(uri, headers: {
        'Content-Type': 'application/json'
      }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("CurrentMonthDashboardResponse: ${response.body}");
        print("CurrentMonthDashboardResponse QueryParams: $uri");
      }

      final body = json.decode(response.body);

      if (response.statusCode == 200) {
        return CurrentMonthDashboardModel.fromJson(body);
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          return CurrentMonthDashboardModel.fromJson(body);
        } else {
          throw Exception('CurrentMonthDashboard Data Fail');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to CurrentMonthDashboard Data: $e');
    }
  }

  Future<VisitTypeModel> visitTypeListResponse() async {
    try {
      var response = await http.get(Uri.parse(Constant.GetVisitTypeList),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("VisitTypeListResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = VisitTypeModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = VisitTypeModel.fromJson(body);
          return user;
        } else {
          throw Exception('Visit Type List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Visit Type Data : $e');
    }
  }

  Future<EmployeeListModel> employeeListResponse() async {
    try {
      var QueryParams =  {
        "UserID": GetStorage().read('UserID'),
      };
      var Url = Uri.parse(Constant.GET_MANAGER_EMPLOYEE_LIST).replace(queryParameters: QueryParams);
      var response = await http.get(
          Uri.parse(Constant.GET_MANAGER_EMPLOYEE_LIST).replace(queryParameters: QueryParams),
          // body: json.encode({
          //   "UserID": GetStorage().read('UserID'),
          // }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("employeeListResponse: ${response.body}");
        print("employeeListResponse: ${Url}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = EmployeeListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = EmployeeListModel.fromJson(body);
          return user;
        } else {
          throw Exception('Employee List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Employee Data : $e');
    }
  }

  Future<ManagerAlongPersonModel> managerAlongPersonResponse() async {
    try {
      var response = await http
          .get(Uri.parse(Constant.GET_MANAGER_ALONG_USER_LIST), headers: {
        'Content-Type': 'application/json'
      }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("managerAlongPersonResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ManagerAlongPersonModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ManagerAlongPersonModel.fromJson(body);
          return user;
        } else {
          throw Exception('managerAlongPerson  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to managerAlongPersonData : $e');
    }
  }

  Future<BrandMasterListModel> brandMasterListResponse(String ItemID) async {
    try {
      final queryParams = {
        "ItemID": ItemID,
      };
      var url = Uri.parse(Constant.GET_BRAND_LIST).replace(queryParameters: queryParams);
      var response = await http.get(Uri.parse(Constant.GET_BRAND_LIST).replace(queryParameters: queryParams),
          // body: json.encode({
          //   "ItemID": ItemID,
          // }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("brandMasterListResponse: ${response.body}");
        print("brandMasterListResponse QueryParams : ${url}");
        // print("brandMasterListResponse request_ItemID: ${json.encode({
        //       "ItemID": ItemID,
        //     })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = BrandMasterListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = BrandMasterListModel.fromJson(body);
          return user;
        } else {
          throw Exception('Brand Brand Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Brand Data : $e');
    }
  }

  Future<CancelOrderModel> cancelOrderResponse(String OrderID) async {
    try {
      var response = await http.post(Uri.parse(Constant.CANCEL_ORDER),
          body: json.encode({
            "OrderID": OrderID,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("cancelOrderResponse: ${response.body}");
        print("cancelOrderResponse request_ItemID: ${json.encode({
              "OrderID": OrderID,
            })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = CancelOrderModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = CancelOrderModel.fromJson(body);
          return user;
        } else {
          throw Exception('Cancel Order Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Brand Data : $e');
    }
  }

  Future<ItemMasterListModel> itemMasterListResponse() async {
    try {
      var response = await http.get(Uri.parse(Constant.GET_ITEM_LIST),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("itemMasterListResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ItemMasterListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ItemMasterListModel.fromJson(body);
          return user;
        } else {
          throw Exception('Item Master Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Item Data : $e');
    }
  }

  Future<DistributorListModel> distributorUserListResponse() async {
    try {
      final queryParams = {
        "UserID": GetStorage().read('UserID').toString(),
      };

      // Build full URL with query string
      final uri = Uri.parse(Constant.Distributor_list)
          .replace(queryParameters: queryParams);

      var response = await http.get(Uri.parse(Constant.Distributor_list).replace(queryParameters: queryParams),
          // body: json.encode({
          //   "UserID": GetStorage().read('UserID'),
          // }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("distributorUserListResponse: ${response.body}");
        print("distributorUserListResponse QueryParams : ${uri}");
        print("distributorUserListResponse: ${json.encode({
              "UserID": GetStorage().read('UserID'),
            })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = DistributorListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = DistributorListModel.fromJson(body);
          return user;
        } else {
          throw Exception('DistributorUserList Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to DistributorUserList Data : $e');
    }
  }

  Future<AddVisitImageModel> addVisitImageResponse(
      File? data, String? id) async {
    Uint8List? binaryImage = await data!.readAsBytes();

    try {
      var headers = {
        'Content-Type': 'image/jpg',
        'Accept': '*/*',
        'Content-Length': binaryImage.length.toString(),
        'Connection': 'keep-alive',
      };
 var Url =  Uri.parse("${Constant.VISIT_IMAGE_UPLOAD}/${id}");
      var response = await http.post(
          Uri.parse("${Constant.VISIT_IMAGE_UPLOAD}/${id}"),
          headers: headers,
          body: binaryImage);

      print("data path + ${path.basename(data.path)}");

      final Map<String, dynamic> body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = AddVisitImageModel.fromJson(body);
        print("addVisitImageResponse response + ${body}");
        print("addVisitImageResponse Url+ ${Url}");
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddVisitImageModel.fromJson(body);
          return user;
        } else {
          throw Exception('Image fail');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<AddPaymentImageModel> addPaymentImageResponse(
      File? data, String? id) async {
    Uint8List? binaryImage = await data!.readAsBytes();

    try {
      var headers = {
        'Content-Type': 'image/jpg',
        'Accept': '*/*',
        'Content-Length': binaryImage.length.toString(),
        'Connection': 'keep-alive',
      };

      var response = await http.post(
          Uri.parse("${Constant.PAYMENT_IMAGE_UPLOAD}/${id}"),
          headers: headers,
          body: binaryImage);

      print("data path + ${path.basename(data.path)}");

      final Map<String, dynamic> body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = AddPaymentImageModel.fromJson(body);
        print("response + ${body}");
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddPaymentImageModel.fromJson(body);
          return user;
        } else {
          throw Exception('Image fail');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<AddExpenseModel> addExpenseEntryResponse(
    String CustomerID,
    String ExpenseDate,
    String ExpenseTypeID,
    String ExpenseDetail,
    String Amount,
  ) async {
    try {
      var response = await http.post(Uri.parse(Constant.ADD_EXPENSE),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "ExpenseDate": ExpenseDate,
            "ExpenseTypeID": ExpenseTypeID,
            "ExpenseDetail": ExpenseDetail,
            "Amount": Amount,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(Duration(seconds: 5));

      if (kDebugMode) {
        print("addExpenseResponse: ${json.encode({
              "UserID": GetStorage().read('UserID'),
              "ExpenseDate": ExpenseDate,
              "ExpenseTypeID": ExpenseTypeID,
              "ExpenseDetail": ExpenseDetail,
              "Amount": Amount,
            })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddExpenseModel.fromJson(body);

        return user;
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
        var user = AddExpenseModel.fromJson(body);
        return user;
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to load addExpenseResponse Fail: $e');
    }
  }

  Future<AddPaymentModel> addPaymentEntryResponse(
    String CustomerID,
    String PaymentDate,
    String Amount,
    String Remarks,
    String PaymentMode,
  ) async {
    try {
      var response = await http.post(Uri.parse(Constant.ADD_PAYMENT),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "CustomerID": CustomerID,
            "PaymentDate": PaymentDate,
            "Amount": Amount,
            "Remarks": Remarks,
            "PaymentMode": PaymentMode,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("addExpenseResponse: ${json.encode({
              "UserID": GetStorage().read('UserID'),
              "CustomerID": CustomerID,
              "PaymentDate": PaymentDate,
              "Amount": Amount,
              "Remarks": Remarks,
              "PaymentMode": PaymentMode,
            })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddPaymentModel.fromJson(body);

        return user;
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
        var user = AddPaymentModel.fromJson(body);
        return user;
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to load addPaymentEntryResponse Fail: $e');
    }
  }

  Future<AddPaymentModel> editPaymentResponse(
    String PaymentID,
    String CustomerID,
    String PaymentDate,
    String Amount,
    String Remarks,
    String PaymentMode,
  ) async {
    try {
      var response = await http.post(Uri.parse(Constant.EDIT_PAYMENT),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "CustomerID": CustomerID,
            "PaymentID": PaymentID,
            "PaymentDate": PaymentDate,
            "Amount": Amount,
            "Remarks": Remarks,
            "PaymentMode": PaymentMode,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("editPaymentResponse: ${json.encode({
              "UserID": GetStorage().read('UserID'),
              "CustomerID": CustomerID,
              "PaymentID": PaymentID,
              "PaymentDate": PaymentDate,
              "Amount": Amount,
              "Remarks": Remarks,
              "PaymentMode": PaymentMode,
            })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddPaymentModel.fromJson(body);

        return user;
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
        var user = AddPaymentModel.fromJson(body);
        return user;
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to load editPaymentResponse Fail: $e');
    }
  }

  Future<AddExpenseModel> editExpenseEntryResponse(
    String ExpenseEntryID,
    String CustomerID,
    String ExpenseDate,
    String ExpenseTypeID,
    String ExpenseDetail,
    String Amount,
  ) async {
    try {
      var response = await http.post(Uri.parse(Constant.EDIT_EXPENSE),
          body: json.encode({
            "userId": GetStorage().read('UserID'),
            "CustomerID": CustomerID,
            "ExpenseEntryID": ExpenseEntryID,
            "ExpenseDate": ExpenseDate,
            "ExpenseTypeID": ExpenseTypeID,
            "ExpenseDetail": ExpenseDetail,
            "Amount": Amount,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("addExpenseResponse: ${json.encode({
              "userId": GetStorage().read('UserID'),
              "CustomerID": CustomerID,
              "ExpenseDate": ExpenseDate,
              "ExpenseTypeID": ExpenseTypeID,
              "ExpenseDetail": ExpenseDetail,
              "Amount": Amount,
            })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddExpenseModel.fromJson(body);

        return user;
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
        var user = AddExpenseModel.fromJson(body);
        return user;
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to load addExpenseResponse Fail: $e');
    }
  }

  Future<AddExpenseImageModel> addExpenseEntryImage(
      File? data, String? ExpenseID) async {
    Uint8List? binaryImage = await data!.readAsBytes();

    try {
      var headers = {
        'Content-Type': 'image/jpg',
        'Accept': '*/*',
        'Content-Length': binaryImage.length.toString(),
        'Connection': 'keep-alive',
      };

      var url = Uri.parse("${Constant.ADD_EXPENSE_IMAGE_UPLOAD}/${ExpenseID}");
      var response = await http.post(
          Uri.parse("${Constant.ADD_EXPENSE_IMAGE_UPLOAD}/${ExpenseID}"),
          headers: headers,
          body: binaryImage);

      print("data path + ${path.basename(data.path)}");
      print("url + ${Constant.ADD_EXPENSE_IMAGE_UPLOAD}/${ExpenseID}");

      final Map<String, dynamic> body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = AddExpenseImageModel.fromJson(body);
        print("addExpenseEntryImage response + ${body}");
        print("addExpenseEntryImage response + ${url}");
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddExpenseImageModel.fromJson(body);
          return user;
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
          var user = AddExpenseImageModel.fromJson(body);
          return user;
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception(e);
    }
  }

  Future<AddLeadFollowUpModel> addLeadFollowUpResponse(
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
  ) async {
    var response = await http.post(Uri.parse(Constant.AddLeadFollowUp),
        body: json.encode({
          "leadFollowUpID": leadFollowUpID,
          "leadID": leadID,
          "leadNo": leadNo,
          "patientName": patientName,
          "diseaseName": diseaseName,
          "followupDetails": followupDetails,
          "personName": personName,
          "nextFollowupVisitDate": nextFollowupVisitDate,
          "crBy": crBy,
          "status": status,
          "followUpNo": followUpNo,
          "followupDate": followupDate,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("add Lead FollowUp Response: ${response.body}");
      print("add Lead FollowUp Response: ${json.encode({
        "leadFollowUpID": leadFollowUpID,
        "leadID": leadID,
        "leadNo": leadNo,
        "patientName": patientName,
        "diseaseName": diseaseName,
        "followupDetails": followupDetails,
        "personName": personName,
        "nextFollowupVisitDate": nextFollowupVisitDate,
        "crBy": crBy,
        "status": status,
        "followUpNo": followUpNo,
        "followupDate": followupDate,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddLeadFollowUpModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddLeadFollowUpModel.fromJson(body);

        return user;
      } else {
        throw Exception('add Lead FollowUp Fail ');
      }
    }
  }

  Future<UpdateLeadFollowUpModel> editLeadFollowUpResponse(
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
  ) async {
    var response = await http.post(Uri.parse(Constant.UpdateLeadFollowUp),
        body: json.encode({
          "leadFollowUpID": leadFollowUpID,
          "leadID": leadID,
          "leadNo": leadNo,
          "patientName": patientName,
          "diseaseName": diseaseName,
          "followupDetails": followupDetails,
          "personName": personName,
          "nextFollowupVisitDate": nextFollowupVisitDate,
          "crBy": crBy,
          "status": status,
          "followUpNo": followUpNo,
          "followupDate": followupDate,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("edit Lead FollowUp Response: ${response.body}");
      print("Edit Lead Follow List Response: ${json.encode({
        "leadFollowUpID": leadFollowUpID,
        "leadID": leadID,
        "leadNo": leadNo,
        "patientName": patientName,
        "diseaseName": diseaseName,
        "followupDetails": followupDetails,
        "personName": personName,
        "nextFollowupVisitDate": nextFollowupVisitDate,
        "crBy": crBy,
        "status": status,
        "followUpNo": followUpNo,
        "followupDate": followupDate,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = UpdateLeadFollowUpModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = UpdateLeadFollowUpModel.fromJson(body);
        return user;
      } else {
        throw Exception('Edit Lead Follow Fail');
      }
    }
  }

  Future<LeadFollowUpModel> leadFollowUpListResponse(String LeadID,String Status ) async {
    var QueryParams = {
      "LeadID": LeadID,
      "Status": Status,
      "Start": "0",
      "Length": "100000",
    };
    var Url = Uri.parse(Constant.LeadFollowUp).replace(queryParameters: QueryParams);
    var response = await http.get(Uri.parse(Constant.LeadFollowUp).replace(queryParameters: QueryParams),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("leadFollowUpListResponse: ${response.body}");
      print("leadFollowUpListResponse QueryParams : ${QueryParams}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = LeadFollowUpModel.fromJson(body);
      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = LeadFollowUpModel.fromJson(body);
        return user;
      } else {
        throw Exception('FollowUp List  Fail ');
      }
    }
  }

  Future<GetVisitListModel> visitMonthListResponse(
      String? Month, String? Year, String type) async {
    try {
      var QueryPramas = {
        "UserID": GetStorage().read('UserID'),
        "Month": Month,
        "Year": Year,
        "type": type,
      };
      var Url = Uri.parse(Constant.GET_VISIT).replace(queryParameters: QueryPramas);
      var response = await http.get(Uri.parse(Constant.GET_VISIT).replace(queryParameters: QueryPramas),
          // body: json.encode({
          //   "UserID": GetStorage().read('UserID'),
          //   "Month": Month,
          //   "Year": Year,
          //   "type": type,
          // }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("VisitListResponse: ${response.body}");
        print("VisitListResponse QueryParams : ${Url}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetVisitListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetVisitListModel.fromJson(body);
          return user;
        } else {
          throw Exception('VisitListResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to VisitListResponse Data : $e');
    }
  }

  Future<GetSalesModel> getSalesListResponse(
      String? Month, String? Year) async {
    try {
      var response = await http.post(Uri.parse(Constant.GETSALESLIST),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "Month": Month,
            "Year": Year,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getPaymentListResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetSalesModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetSalesModel.fromJson(body);
          return user;
        } else {
          throw Exception('getSalesListResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getSalesListResponse Data : $e');
    }
  }

  Future<ChangePasswordModel> changePasswordResponse(
      String OldPassword, String NewPassword, String ConfirmPassword) async {
    try {
      var response = await http.post(Uri.parse(Constant.CHANGEPASSWORD),
          body: json.encode({
            'UserID': GetStorage().read('UserID'),
            'OldPassword': OldPassword,
            'NewPassword': NewPassword,
            'ConfirmPassword': ConfirmPassword
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("changePasswordResponse: ${response.body}");
        print("changePasswordResponse: ${json.encode({
          'UserID': GetStorage().read('UserID'),
          'OldPassword': OldPassword,
          'NewPassword': NewPassword,
          'ConfirmPassword': ConfirmPassword
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ChangePasswordModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ChangePasswordModel.fromJson(body);
          return user;
        } else {
          throw Exception('Password not changed');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Password  not changed Data : $e');
    }
  }

  Future<GetPaymentModel> getPaymentListResponse(
      String? Month, String? Year) async {
    try {
      var response = await http.post(Uri.parse(Constant.GETPAYMENTLIST),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "Month": Month,
            "Year": Year,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getPaymentListResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetPaymentModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetPaymentModel.fromJson(body);
          return user;
        } else {
          throw Exception('getPaymentListResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getPaymentListResponse Data : $e');
    }
  }

  Future<SearchPaymentModel> searchPaymentResponse(
      String? FromDate, String? ToDate, String CustomerID) async {
    try {
      var response = await http.post(Uri.parse(Constant.SEARCHPAYMENTLIST),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "FromDate": FromDate,
            "ToDate": ToDate,
            "CustomerID": CustomerID,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("SearchVisitListResponse: ${json.encode({
              "UserID": GetStorage().read('UserID'),
              "FromDate": FromDate,
              "ToDate": ToDate,
              "CustomerID": CustomerID,
            })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = SearchPaymentModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = SearchPaymentModel.fromJson(body);
          return user;
        } else {
          throw Exception('searchPaymentResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to searchPaymentResponse Data : $e');
    }
  }

  Future<SearchSalesModel> searchSalesResponse(
      String? FromDate, String? ToDate, String CustomerID) async {
    try {
      var response = await http.post(Uri.parse(Constant.SEARCHSALES),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "FromDate": FromDate,
            "ToDate": ToDate,
            "CustomerID": CustomerID,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("searchSalesResponse: ${json.encode({
              "UserID": GetStorage().read('UserID'),
              "FromDate": FromDate,
              "ToDate": ToDate,
              "CustomerID": CustomerID,
            })}");
        print("searchSalesResponse_body: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = SearchSalesModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = SearchSalesModel.fromJson(body);
          return user;
        } else {
          throw Exception('searchSalesResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to searchSalesResponse Data : $e');
    }
  }

  Future<SearchVisitModel> searchVisitsResponse(
      String? FromDate, String? ToDate, String CustomerID) async {
    try {
      var QueryParams = {
        "UserID": GetStorage().read('UserID'),
        "FromDate": FromDate,
        "ToDate": ToDate,
        "CustomerID": CustomerID,
      };
      var Url = Uri.parse(Constant.SEARCH_VISIT).replace(queryParameters: QueryParams);
      var response = await http.get(Uri.parse(Constant.SEARCH_VISIT).replace(queryParameters: QueryParams),
          // body: json.encode({
          //   "UserID": GetStorage().read('UserID'),
          //   "FromDate": FromDate,
          //   "ToDate": ToDate,
          //   "CustomerID": CustomerID,
          // }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("SearchVisitListResponse: ${response.body})}");
        print("SearchVisitListResponse: ${Url})}");
        print("SearchVisitListResponse: ${json.encode({
            "UserID": GetStorage().read('UserID'),
            "FromDate": FromDate,
            "ToDate": ToDate,
            "CustomerID": CustomerID,
          })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = SearchVisitModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = SearchVisitModel.fromJson(body);
          return user;
        } else {
          throw Exception('SearchVisitListResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to SearchVisitListResponse Data : $e');
    }
  }

  Future<UpdateVisitModel> updateVisitResponse(
      String VisitEntryID,
      String VisitDetails,
      String CustomerID,
      String ManagerUserID,
      String NextFollowupDate) async {
    try {
      var response = await http.post(Uri.parse(Constant.UPDATE_VISIT),
          body: json.encode({
            "VisitEntryID": VisitEntryID,
            "VisitDetails": VisitDetails,
            "Lat": "${GetStorage().read('lat')}",
            "UserID": GetStorage().read('UserID'),
            "Long": "${GetStorage().read('long')}",
            "CustomerID": CustomerID,
            "NextFollowupDate": NextFollowupDate,
            // "ManagerUserID": ManagerUserID,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("UpdateVisitResponse: ${response.body}");
        print("updateVisitResponse request_params: ${json.encode({
              "VisitEntryID": VisitEntryID,
              "VisitDetails": VisitDetails,
              "Lat": "${GetStorage().read('lat')}",
              "UserID": GetStorage().read('UserID'),
              "Long": "${GetStorage().read('long')}",
              "CustomerID": CustomerID,
              "NextFollowupDate": NextFollowupDate,
              // "ManagerUserID": ManagerUserID,
            })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = UpdateVisitModel.fromJson(body);

        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = UpdateVisitModel.fromJson(body);
          return user;
        } else {
          throw Exception('UpdateVisitResponse Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to updateVisit Data : $e');
    }
  }

  Future<AddVisitModel> addVisitResponse(String VisitDetails) async {
    try {
      var response = await http.post(Uri.parse(Constant.ADD_VISIT),
          body: json.encode({
            "userID": GetStorage().read('UserID'),
            // "visitTypeID": GetStorage().read('VisitTypeID'),
            "visitDetails": VisitDetails,
            "lat": "${GetStorage().read('lat')}",
            "long": "${GetStorage().read('long')}",
            "customerID": GetStorage().read('CustomerID'),
            // "managerUserID": GetStorage().read('ManagerUserID'),
            "createdBy": GetStorage().read('name'),
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("Response status Code : ${response.statusCode}");
        print("AddVisitResponse: ${json.encode({
              "userID": GetStorage().read('UserID'),
              // "visitTypeID": GetStorage().read('VisitTypeID'),
              "visitDetails": VisitDetails,
              "lat": "${GetStorage().read('lat')}",
              "long": "${GetStorage().read('long')}",
              "customerID": GetStorage().read('CustomerID'),
              // "managerUserID": GetStorage().read('ManagerUserID'),
              "createdBy": GetStorage().read('name'),
            })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddVisitModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddVisitModel.fromJson(body);

          return user;
        } else {
          throw Exception('Visit Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Visit Data : $e');
    }
  }

  Future<CustomerListModel> customerListResponse(String CompanyName) async {
    try {
      var QueryParams = {
        "UserID": GetStorage().read('UserID'),
        "CustomerName": CompanyName,
      };
      var response = await http.get(Uri.parse(Constant.GetCustomerList).replace(queryParameters: QueryParams),
          // body: json.encode({
          //   "UserID": GetStorage().read('UserID'),
          //   "CustomerName": CompanyName,
          // }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("customerListResponse: ${response.body}");
        print("request_customer_params: ${json.encode({
              "UserID": GetStorage().read('UserID'),
              "CustomerName": CompanyName,
            })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = CustomerListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = CustomerListModel.fromJson(body);
          return user;
        } else {
          throw Exception('Customer List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Customer Data : $e');
    }
  }

  Future<CustomerDropdownModel> customerDropdownResponse() async {
    try {
      final queryParams = {
        "UserID": GetStorage().read('UserID'),
      };
      var url = Uri.parse(Constant.CustomerDropdown).replace(queryParameters: queryParams);
      var response = await http.get(Uri.parse(Constant.CustomerDropdown).replace(queryParameters: queryParams),
          // body: json.encode({
          //   "UserID": GetStorage().read('UserID'),
          //   // "CustomerName": CompanyName,
          // }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("customerDropdownResponse: ${response.body}");
        print("customerDropdownResponse QueryParams: ${url}");
        print("customerDropdownResponse : ${json.encode({
              "UserID": GetStorage().read('UserID'),
              // "CustomerName": CompanyName,
            })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = CustomerDropdownModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = CustomerDropdownModel.fromJson(body);
          return user;
        } else {
          throw Exception('customerDropdown  List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to customerDropdownResponse Data : $e');
    }
  }

  Future<SearchExpenseModel> searchExpenseResponse(
    String? FromDate,
    String? ToDate,
    String CustomerID,
  ) async {
    try {
      var QueryParams = {
        "UserID": GetStorage().read('UserID'),
        "FromDate": FromDate,
        "ToDate": ToDate,
        "CustomerID": CustomerID,
      };
      var Url = Uri.parse(Constant.SEARCH_EXPENSE).replace(queryParameters: QueryParams);
      var response = await http.get(Uri.parse(Constant.SEARCH_EXPENSE).replace(queryParameters: QueryParams),
          // body: json.encode({
          //   "UserID": GetStorage().read('UserID'),
          //   "FromDate": FromDate,
          //   "ToDate": ToDate,
          //   "CustomerID": CustomerID,
          // }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("SearchExpenseListResponse: ${response.body}");
        print("SearchExpenseListResponse: ${Url}");
        print("SearchExpenseListResponse: ${json.encode({
            "UserID": GetStorage().read('UserID'),
            "FromDate": FromDate,
            "ToDate": ToDate,
            "CustomerID": CustomerID,
          })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = SearchExpenseModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = SearchExpenseModel.fromJson(body);
          return user;
        } else {
          throw Exception('SearchExpenseListResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to SearchExpenseResponse Data : $e');
    }
  }

  Future<CityListModel> getCityListResponse(String StateID) async {
    var QueryParams = {
      "StateID": StateID
    };
    var Url = Uri.parse(Constant.CITY_LIST).replace(queryParameters: QueryParams);
    var response = await http.get(Uri.parse(Constant.CITY_LIST).replace(queryParameters: QueryParams),
        // body: json.encode({"StateID": StateID}),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("cityListResponse: ${response.body}");
      print("cityListResponse: ${Url}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = CityListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = CityListModel.fromJson(body);
          return user;
        } else {
          throw Exception('city List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<StateListModel> getStateListResponse() async {
    var QueryParams = {
      "Status": "1",
      "Start": "0",
      "Length": "100000",
    };
    var Url = Uri.parse(Constant.STATE_LIST).replace(queryParameters: QueryParams);
    var response = await http.get(Uri.parse(Constant.STATE_LIST).replace(queryParameters: QueryParams),
        headers: {
      'Content-Type': 'application/json'
    }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("stateListResponse: ${response.body}");
      print("stateListResponse: ${Url}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = StateListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = StateListModel.fromJson(body);
          return user;
        } else {
          throw Exception('state List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<GetExpenseListModel> expenseMonthListResponse(
      String? Month, String? Year) async {
    try {
      var QueryParams = {
        "UserID": GetStorage().read('UserID'),
        "Month": Month,
        "Year": Year,
      };
      var Url = Uri.parse(Constant.GET_EXPENSE).replace(queryParameters: QueryParams);
      var response = await http.get(Uri.parse(Constant.GET_EXPENSE).replace(queryParameters: QueryParams),
          // body: json.encode({
          //   "UserID": GetStorage().read('UserID'),
          //   "Month": Month,
          //   "Year": Year,
          // }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("ExpenseListResponse: ${response.body}");
        print("ExpenseListResponse: ${Url}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetExpenseListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetExpenseListModel.fromJson(body);
          return user;
        } else {
          throw Exception('ExpenseListResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to ExpenseListResponse  : $e');
    }
  }

  Future<ViewPaymentModel> viewPaymentListResponse(String PaymentID) async {
    try {
      var response = await http.post(Uri.parse(Constant.VIEW_PAYMENT),
          body: json.encode({
            "PaymentID": PaymentID,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("viewPaymentListResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ViewPaymentModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ViewPaymentModel.fromJson(body);
          return user;
        } else {
          throw Exception('Payment List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Payment Data : $e');
    }
  }

  Future<ViewExpenseModel> viewExpenseListResponse(
      String ExpenseEntryID) async {
    try {
      var QueryParams = {
        "ExpenseEntryID": ExpenseEntryID,
      };
      var Url = Uri.parse(Constant.VIEW_EXPENSE).replace(queryParameters: QueryParams);
      var response = await http.get(Uri.parse(Constant.VIEW_EXPENSE).replace(queryParameters: QueryParams),
          // body: json.encode({
          //   "ExpenseEntryID": ExpenseEntryID,
          // }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("expenseListResponse: ${response.body}");
        print("expenseListResponse: ${Url}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ViewExpenseModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ViewExpenseModel.fromJson(body);
          return user;
        } else {
          throw Exception('Expense List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Expense Data : $e');
    }
  }

  Future<AddCustomerModel> addCustomerResponse(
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
  ) async {
    // String todayDate = DateFormat("yyy/MM/dd HH:mm:ss").format(DateTime.now());
    var response = await http.post(Uri.parse(Constant.ADD_CUSTOMER),
        body: json.encode({
          'UserID': GetStorage().read('UserID'),
          'CompanyName': CompanyName,
          'GSTNo': "${GSTNo}",
          'Address': Address,
          'StateID': StateID,
          'CityID': CityID,
          'Mobile': "${Mobile}",
          'Email': Email,
          // 'CreditDays': CreditDays,
          'PinCode': "${PinCode}",
          'Bit': Bit,
          "Lat": "${GetStorage().read('lat')}",
          "Long": '${GetStorage().read('long')}',
          // "InTime": todayDate,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("addCustomerResponse: ${response.body}");
      print(" addCustomerResponse request_params : ${json.encode({
        'UserID': GetStorage().read('UserID'),
        'CompanyName': CompanyName,
        'GSTNo': "${GSTNo}",
        'Address': Address,
        'StateID': StateID,
        'CityID': CityID,
        'Mobile': "${Mobile}",
        'Email': Email,
        // 'CreditDays': CreditDays,
        'PinCode': "${PinCode}",
        'Bit': Bit,
        "Lat": "${GetStorage().read('lat')}",
        "Long": '${GetStorage().read('long')}',
        // "InTime": todayDate,
          })}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddCustomerModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddCustomerModel.fromJson(body);
          return user;
        } else {
          throw Exception('add Customer failed');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<AddCustomerModel> editCustomerResponse(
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
  ) async {
    var response = await http.post(Uri.parse(Constant.EDIT_CUSTOMER),
        body: json.encode({
          'UserID': GetStorage().read('UserID'),
          'CompanyName': CompanyName,
          'CompanyID': CompanyID,
          'GSTNo': GSTNo,
          'Address': Address,
          'StateID': StateID,
          'CityID': CityID,
          'Mobile': Mobile,
          'Email': Email,
          // 'CreditDays': CreditDays,
          'PinCode': PinCode,
          'Bit': Bit,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("editCustomerResponse: ${response.body}");
      print("editCustomerResponse req_Response: ${json.encode({
            'UserID': GetStorage().read('UserID'),
            'CompanyName': CompanyName,
            'CompanyID': CompanyID,
            'GSTNo': GSTNo,
            'Address': Address,
            'StateID': StateID,
            'CityID': CityID,
            'Mobile': Mobile,
            'Email': Email,
            // 'CreditDays': CreditDays,
            'PinCode': PinCode,
            'Bit': Bit,
          })}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddCustomerModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddCustomerModel.fromJson(body);
          return user;
        } else {
          throw Exception('edit Customer failed');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<ViewCustomerListModel> viewCustomerListResponse(
      String CompanyID) async {
    try {
      var QueryParams = {
        "CompanyID": CompanyID
      };
      var url = Uri.parse(Constant.VIEW_CUSTOMER).replace(queryParameters: QueryParams);
      var response = await http.get(Uri.parse(Constant.VIEW_CUSTOMER).replace(queryParameters: QueryParams),
          // body: json.encode({
          //   "CompanyID": CompanyID,
          // }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("viewCustomerListResponse: ${response.body}");
        print("viewCustomerListResponse QueryParams: ${url}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ViewCustomerListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ViewCustomerListModel.fromJson(body);
          return user;
        } else {
          throw Exception('viewCustomerList Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Customer Data : $e');
    }
  }

  Future<AddOrderModel> editRequirementsResponse(
    String OrderDate,
    String DeliveryDate,
    String Remarks,
    String TotalAmount,
    // String OrderDetailsJson,
      List<Map<String, dynamic>> OrderDetailsJson,
    String OrderID,
  ) async {
    var response = await http.post(Uri.parse(Constant.EDIT_ORDER),
        body: json.encode({
          "OrderID": OrderID,
          "UserID": GetStorage().read('UserID'),
          "CustomerID": GetStorage().read('CustomerID'),
          "DistributorUserID": GetStorage().read('DistributorUserID'),
          "OrderDate": OrderDate,
          "DeliveryDate": DeliveryDate,
          "Remarks": Remarks,
          "TotalAmount": TotalAmount,
          "OrderDetailsJson": OrderDetailsJson,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("EditRequirementsResponse: ${json.encode({
            "OrderID": OrderID,
            "UserID": GetStorage().read('UserID'),
            "CustomerID": GetStorage().read('CustomerID'),
            "DistributorUserID": GetStorage().read('DistributorUserID'),
            "OrderDate": OrderDate,
            "DeliveryDate": DeliveryDate,
            "Remarks": Remarks,
            "TotalAmount": TotalAmount,
            "OrderDetailsJson": OrderDetailsJson,
          })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddOrderModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddOrderModel.fromJson(body);
        return user;
      } else {
        throw Exception('EditRequirementsResponse Fail ');
      }
    }
  }

  Future<AddOrderImageModel> addOrderImage(
      File? data, String? orderEntryID) async {
    print("File path: ${data?.path}");
    Uint8List? binaryImage = await data!.readAsBytes();

    try {
      var headers = {
        'Content-Type': 'image/jpg',
        'Accept': '*/*',
        'Content-Length': binaryImage.length.toString(),
        'Connection': 'keep-alive',
      };

      var response = await http.post(
          Uri.parse("${Constant.ADD_EXPENSE_IMAGE_UPLOAD}/${orderEntryID}"),
          headers: headers,
          body: binaryImage);

      print("data path + ${path.basename(data.path)}");

      final Map<String, dynamic> body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = AddOrderImageModel.fromJson(body);
        print("response + ${body}");
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddOrderImageModel.fromJson(body);
          return user;
        } else {
          throw Exception(e);
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<SearchOrderModel> searchRequirementsResponse(
      String? FromDate, String? ToDate) async {
    var QueryParams = {
      "UserID": GetStorage().read('UserID'),
      "UserType": GetStorage().read('UserType'),
      "FromDate": FromDate,
      "ToDate": ToDate,
      "CustomerID": GetStorage().read('CustomerID'),
    };
    var Url = Uri.parse(Constant.SEARCH_ORDER).replace(queryParameters: QueryParams);
    var response = await http.get(Uri.parse(Constant.SEARCH_ORDER).replace(queryParameters: QueryParams),
        // body: json.encode({
        //   "UserID": GetStorage().read('UserID'),
        //   "UserType": GetStorage().read('UserType'),
        //   "FromDate": FromDate,
        //   "ToDate": ToDate,
        //   "CustomerID": GetStorage().read('CustomerID'),
        // }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("SearchRequirementsListResponse: ${response.body}");
      print("SearchRequirementsListResponse: ${Url}");
      print("SearchRequirementsListResponse: ${json.encode({
          "UserID": GetStorage().read('UserID'),
          "UserType": GetStorage().read('UserType'),
          "FromDate": FromDate,
          "ToDate": ToDate,
          "CustomerID": GetStorage().read('CustomerID'),
        })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = SearchOrderModel.fromJson(body);
      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = SearchOrderModel.fromJson(body);
        return user;
      } else {
        throw Exception('SearchRequirementsListResponse List  Fail ');
      }
    }
  }

  Future<GetOrderListModel> getRequirementsResponse(
    String? Month,
    String? Year,
    String? OrderTodayDate,
  ) async {

    final dateFormatter = DateFormat('yyyy-MM-dd');
    // Format current date for DateController
    DateController.text = dateFormatter.format(DateTime.now());
var QueryParameters = {
  "UserID": GetStorage().read('UserID'),
  "UserType": GetStorage().read('UserType'),
  "Month": Month,
  "Year": Year,
  if (GetStorage().read("dateOrder") == true)
    'OrderTodayDate': DateController.text,
};
var url = Uri.parse(Constant.GET_ORDER).replace(queryParameters:QueryParameters );
    var response = await http.get(Uri.parse(Constant.GET_ORDER).replace(queryParameters:QueryParameters ),
        // body: json.encode({
        //   "UserID": GetStorage().read('UserID'),
        //   "UserType": GetStorage().read('UserType'),
        //   "Month": Month,
        //   "Year": Year,
        //   if (GetStorage().read("dateOrder") == true)
        //     'OrderTodayDate': DateController.text,
        // }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getRequirementsResponse: ${response.body}");
      print("getRequirementsResponse QueryParameters: ${url}");
      print("getRequirementsResponse request_params: ${json.encode({
            "UserID": GetStorage().read('UserID'),
            "UserType": GetStorage().read('UserType'),
            "Month": Month,
            "Year": Year,
            if (GetStorage().read("dateOrder") == true)
              'OrderTodayDate': DateController.text,
          })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetOrderListModel.fromJson(body);
      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetOrderListModel.fromJson(body);
        return user;
      } else {
        throw Exception('getRequirementsResponse List  Fail ');
      }
    }
  }

  Future<AddOrderModel> addRequirementsResponse(
    String OrderDate,
    String DeliveryDate,
    String Remarks,
    String TotalAmount,
      List<Map<String, dynamic>> OrderDetailsJson,
    //String OrderDetailsJson,
  ) async {
    var response = await http.post(Uri.parse(Constant.ADD_ORDER),
        body: json.encode({
          "UserID": GetStorage().read('UserID'),
          "CustomerID": GetStorage().read('CustomerID'),
          "DistributorUserID": GetStorage().read('DistributorUserID'),
          "OrderDate": OrderDate,
          "DeliveryDate": DeliveryDate,
          "Remarks": Remarks,
          "TotalAmount": TotalAmount,
          "OrderDetailsJson": OrderDetailsJson,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("AddRequirementsResponse: ${json.encode({
            "UserID": GetStorage().read('UserID'),
            "CustomerID": GetStorage().read('CustomerID'),
            "DistributorUserID": GetStorage().read('DistributorUserID'),
            "OrderDate": OrderDate,
            "DeliveryDate": DeliveryDate,
            "Remarks": Remarks,
            "TotalAmount": TotalAmount,
            "OrderDetailsJson": OrderDetailsJson,
          })}");
      print("response : ${response.body}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddOrderModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddOrderModel.fromJson(body);
        return user;
      } else {
        throw Exception('AddRequirementsResponse Fail ');
      }
    }
  }

  Future<viewOrderModel> viewRequirements(String OrderID) async {
    var QueryParams = {"OrderID": OrderID};
    var url = Uri.parse(Constant.VIEW_ORDER).replace(queryParameters: QueryParams);
    var response = await http.get(Uri.parse(Constant.VIEW_ORDER).replace(queryParameters: QueryParams),
        // body: json.encode({"OrderID": OrderID}),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewRequirements ${response.body}");
      print("viewRequirements ${url}");
    }

    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = viewOrderModel.fromJson(body);

        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = viewOrderModel.fromJson(body);
          return user;
        } else {
          throw Exception('ViewRequirements fail');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<DeleteExpenseModel> deleteExpense(String ExpenseEntryID) async {
    var Url = Uri.parse(Constant.DELETE_EXPENSE);
    var response = await http.post(Uri.parse(Constant.DELETE_EXPENSE),
        body: json.encode({"ExpenseEntryID": ExpenseEntryID}),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("delete Expense ${response.body}");
      print("delete Expense ${Url}");
      print(
          "request_params  ${json.encode({"ExpenseEntryID": ExpenseEntryID})}");
    }

    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = DeleteExpenseModel.fromJson(body);

        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = DeleteExpenseModel.fromJson(body);
          return user;
        } else {
          throw Exception('delete Expense');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<GetExpenseTypeListModel> expenseTypeListResponse() async {
    try {
      var response = await http.get(Uri.parse(Constant.EXPENSE_MASTER),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("expenseTypeListResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetExpenseTypeListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetExpenseTypeListModel.fromJson(body);
          return user;
        } else {
          throw Exception('Expense Type List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Expense Type Data : $e');
    }
  }

  Future<PreviousMonthDashboardModel> previousMonthDashboardResponse() async {
    try {
      var response = await http.post(Uri.parse(Constant.PreviousMonthDashboard),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("PreviousMonthDashboardResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = PreviousMonthDashboardModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = PreviousMonthDashboardModel.fromJson(body);
          return user;
        } else {
          throw Exception('PreviousMonthDashboardResponse Data Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to PreviousMonthDashboardResponse Data : $e');
    }
  }

  Future<CurrentLocationModel> currentLocationResponse() async {
    var response = await http.post(Uri.parse(Constant.CurrentLocation),
        body: json.encode({
          "UserID": GetStorage().read('UserID'),
          "Lat": "${GetStorage().read('lat')}",
          "Long": "${GetStorage().read('long')}",
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("currentLocationResponse: ${response.body}");
      print("currentLocationResponse: ${ json.encode({
        "UserID": GetStorage().read('UserID'),
        "Lat": "${GetStorage().read('lat')}",
        "Long": "${GetStorage().read('long')}",
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = CurrentLocationModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = CurrentLocationModel.fromJson(body);
        return user;
      } else {
        throw Exception('CurrentLocationResponse Fail ');
      }
    }
  }

  Future<GoogleMapsModel> googleLocationResponse(String EmployeeID) async {
    try {
      // Determine the UserID to send based on UserType
      String userID;
      if (GetStorage().read("UserType") == "1" ||
          GetStorage().read("UserType") == "2") {
        userID = EmployeeID; // Use provided EmployeeID for UserType 2
      } else {
        userID = GetStorage().read('UserID'); // Default to stored UserID
      }

      // If UserType is 2 and EmployeeID is empty or null, fetch all users
      // Assuming API handles empty UserID to return all users' locations
      var Url= Uri.parse(Constant.GET_CURRENT_LOCATION);
      var QueryParams = {
        "UserID":
        userID.isEmpty ? "" : userID, // Send empty string for all users
      };
      // final requestBody = json.encode({
      //   "UserID":
      //       userID.isEmpty ? "" : userID, // Send empty string for all users
      // });

      var response = await http.get(
        Uri.parse(Constant.GET_CURRENT_LOCATION).replace(queryParameters: QueryParams),
        // body: requestBody,
        headers: {
          'Content-Type': 'application/json',
        },
      ).timeout(
          const Duration(seconds: 10)); // Reduced timeout for practicality

      if (kDebugMode) {
        print("googleLocationResponse request_params --> $Url");
        print("googleLocationResponse: ${response.body}");
      }

      final body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = GoogleMapsModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GoogleMapsModel.fromJson(body);
          return user;
        } else {
          throw Exception(
              'googleLocationResponse Failed: ${response.statusCode}');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("googleLocationResponse Error: $e");
      }
      throw Exception('googleLocationResponse Failed: $e');
    }
  }
  // Future<GoogleMapsModel> googleLocationResponse(String EmployeeID) async {
  //   var response = await http.post(Uri.parse(Constant.GET_CURRENT_LOCATION),
  //       body: json.encode({
  //
  //         // "UserID": GetStorage().read("UserType") == "2"
  //         //     ? EmployeeID
  //         //     : GetStorage().read('UserID'),
  //       }),
  //       headers: {
  //         'Content-Type': 'application/json'
  //       }).timeout(const Duration(seconds: 10000));
  //
  //   if (kDebugMode) {
  //     print("googleLocationResponse request_params -->${json.encode({
  //
  //           // "UserID": GetStorage().read("UserType") == "2"
  //           //     ? EmployeeID
  //           //     : GetStorage().read('UserID'),
  //         })}");
  //     print("googleLocationResponse: ${response.body}");
  //   }
  //   final body = json.decode(response.body);
  //   if (response.statusCode == 200) {
  //     var user = GoogleMapsModel.fromJson(body);
  //
  //     return user;
  //   } else {
  //     if (body['error'] != null && body['error'].isNotEmpty) {
  //       var user = GoogleMapsModel.fromJson(body);
  //       return user;
  //     } else {
  //       throw Exception('googleLocationResponse Fail ');
  //     }
  //   }
  // }

  Future<GetBitModel> getBitResponse() async {
    var queryParams = {
      "UserID": GetStorage().read('UserID'),
    };
    final uri = Uri.parse(Constant.CurrentMonthDashboard)
        .replace(queryParameters: queryParams);
    var response = await http.get(
        Uri.parse(Constant.GetBitList).replace(queryParameters: queryParams),

        // body: json.encode({
        //   "UserID": GetStorage().read('UserID'),
        //   // "Lat": GetStorage().read('lat'),
        //   // "Long": GetStorage().read('long'),
        // }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getBitResponse: ${response.body}");
      print("getBitResponse: ${uri}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetBitModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetBitModel.fromJson(body);
        return user;
      } else {
        throw Exception('getBitResponse Fail ');
      }
    }
  }

  Future<GetCompanyByBitListModel> getCompanyByBitResponse(String Bit) async {
    var queryParams = {
      "UserID": GetStorage().read('UserID'),
      "Bit": Bit, // Use the passed parameter directly
    };
    var uri = Uri.parse(Constant.CurrentMonthDashboard)
        .replace(queryParameters: queryParams);
    var response = await http.get(
        Uri.parse(Constant.GetCompanyByBitList)
            .replace(queryParameters: queryParams),
        // body: json.encode({
        //   "UserID": GetStorage().read('UserID'),
        //   // "Lat": GetStorage().read('lat'),
        //   // "Long": GetStorage().read('long'),
        //   // "Bit":GetStorage().read('Bit'),
        //   "Bit": Bit, // Use the passed parameter directly
        // }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getCompanyByBitResponse: ${response.body}");
      print("getCompanyByBitResponse: ${uri}");
      print("getCompanyByBitResponse: ${json.encode({
            "UserID": GetStorage().read('UserID'),
            // "Lat": GetStorage().read('lat'),
            // "Long": GetStorage().read('long'),
            // "Bit":GetStorage().read('Bit'),
            "Bit": Bit, // Use the passed parameter directly
          })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetCompanyByBitListModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetCompanyByBitListModel.fromJson(body);
        return user;
      } else {
        throw Exception('getCompanyByBitResponse Fail ');
      }
    }
  }

  Future<Uint8List> fetchSalesReturnPdf(String id) async {
    final response = await http
        .get(
          Uri.parse("${Constant.API_PDF_URL}/OrderMasters/GenerateReport/$id"),
        )
        .timeout(const Duration(seconds: 30));

    if (response.statusCode == 200) {
      print("Done generating PDF data");
      print("fetchSalesReturnPdf Response body: ${response.body}");
      print("fetchSalesReturnPdf Response headers: ${response.headers}");
      print(
          "fetchSalesReturnPdf Response API_PDF_URL: ${Constant.API_PDF_URL}/OrderMasters/GenerateReport/$id");

      return response.bodyBytes;
    } else {
      throw Exception(
          "Failed to load salesOrder document PDF: ${response.statusCode}");
    }
  }

  Future<OrderbyDistributorModel> getOrderByDistributorList(
    String DistributorUserID,
    String FromDate,
    String ToDate,
  ) async {
    var QueryParams = {
      "UserId":
      GetStorage().read('employeeid') ?? GetStorage().read("UserID"),
      "DistributorUserID": DistributorUserID,
      "FromDate": FromDate,
      "ToDate": ToDate,
    };
    var Url = Uri.parse(Constant.OrderbyDistributor).replace(queryParameters: QueryParams);
    var response = await http.get(Uri.parse(Constant.OrderbyDistributor).replace(queryParameters: QueryParams),
        // body: json.encode({
        //   "UserId":
        //       GetStorage().read('employeeid') ?? GetStorage().read("UserID"),
        //   "DistributorUserID": DistributorUserID,
        //   "FromDate": FromDate,
        //   "ToDate": ToDate,
        // }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("orderByDistributorList response ${response.body}");
      print("orderByDistributorList response ${Url}");
      print("orderByDistributorList response ${json.encode({
            "UserId":
                GetStorage().read('employeeid') ?? GetStorage().read("UserID"),
            "DistributorUserID": DistributorUserID,
            "FromDate": FromDate,
            "ToDate": ToDate,
          })}");
    }

    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = OrderbyDistributorModel.fromJson(body);

        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = OrderbyDistributorModel.fromJson(body);
          return user;
        } else {
          throw Exception('orderByDistributorList fail');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  // Future<DistributorByUserModel> getDistributorByUserResponse() async {
  //
  //   var response = await http.post(Uri.parse(Constant.DistributorByUser),
  //       body: json.encode({
  //         "UserID": GetStorage().read('UserID'),
  //         // "Lat": GetStorage().read('lat'),
  //         // "Long": GetStorage().read('long'),
  //       }),
  //       headers: {
  //         'Content-Type': 'application/json'
  //       }).timeout(const Duration(seconds: 10000));
  //
  //   if (kDebugMode) {
  //     print("getDistributorByUserResponse: ${response.body}");
  //   }
  //   final body = json.decode(response.body);
  //   if (response.statusCode == 200) {
  //     var user = DistributorByUserModel.fromJson(body);
  //
  //     return user;
  //   } else {
  //     if (body['error'] != null && body['error'].isNotEmpty) {
  //       var user = DistributorByUserModel.fromJson(body);
  //       return user;
  //     } else {
  //       throw Exception('getDistributorByUserResponse Fail ');
  //     }
  //   }
  // }
  Future<DistributorByUserModel> getDistributorByUserResponse(
      String employeeId) async {
    try {
      var QueryParams = {
        "UserID": employeeId,
      };
      var Url = Uri.parse(Constant.DistributorByUser).replace(queryParameters: QueryParams);
      var response = await http.get(
        Uri.parse(Constant.DistributorByUser).replace(queryParameters: QueryParams),
        // body: json.encode({
        //   "UserID": employeeId,
        // }),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("getDistributorByUserResponse: ${response.body}");
        print("getDistributorByUserResponse: ${Url}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = DistributorByUserModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = DistributorByUserModel.fromJson(body);
          return user;
        } else {
          throw Exception('getDistributorByUserResponse Fail');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to fetch distributors: $e');
    }
  }

  Future<Uint8List> oderDistributorPrintResponse(
      String distributorComID, String FromDate) async {
    // Format today's date as dd/MM/yyyy
    String todayDate = DateFormat("dd/MM/yyyy").format(DateTime.now());

    // Prepare request body
    var bodyData = {
      "UserID": GetStorage().read('employeeid') ?? GetStorage().read("UserID"),
      "DistributorComID": distributorComID,
      "FromDate": FromDate,
    };

    // API call
    var response = await http.post(
      Uri.parse("${Constant.API_PDF_URL}/Reports/GenerateReport"),
      body: json.encode(bodyData),
      headers: {'Content-Type': 'application/json'},
    ).timeout(Duration(seconds: 30));

    // Debug logs
    if (kDebugMode) {
      print("📤 Request Body Sent: ${json.encode(bodyData)}");
      print("📥 Response status: ${response.statusCode}");
      print("📑 Response headers: ${response.headers}");
    }

    // Check if response is valid PDF
    if (response.statusCode == 200 &&
        response.bodyBytes.isNotEmpty &&
        response.headers['content-type']?.contains('application/pdf') == true) {
      print("✅ PDF generated successfully");
      return response.bodyBytes;
    } else {
      // Build error message with API response
      // String errorMessage =
      //     "❌ Failed to load Distributor PDF: Status ${response.statusCode}";
      try {
        final body = json.decode(response.body);
        if (body['message'] != null) {
          // errorMessage += ", Message: ${body['message']}";
        }
      } catch (_) {
        // errorMessage += ", Body: ${response.body}";
      }
      throw Exception(e);
    }
  }

  Future<CustomerLocationModel> googleCustomerLocationResponse(
      String UserID) async {
    var QueryParams = {
      "UserID": UserID,
    };
    var Url = Uri.parse(Constant.CustomerLocation).replace(queryParameters: QueryParams);
    var response = await http.get(Uri.parse(Constant.CustomerLocation).replace(queryParameters: QueryParams),
        // body: json.encode({
        //   "UserID": UserID,
        //   // "UserID": GetStorage().read("UserType") == "2"
        //   //     ? EmployeeID
        //   //     : GetStorage().read('UserID'),
        // }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("googleCustomerLocationResponse: ${response.body}");
      print("googleCustomerLocationResponse: ${Url}");
      print("CustomerGoogleLocationResponse request_params -->${json.encode({
            "UserID": UserID,
            // "UserID": GetStorage().read("UserType") == "2"
            //     ? EmployeeID
            //     : GetStorage().read('UserID'),
          })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = CustomerLocationModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = CustomerLocationModel.fromJson(body);
        return user;
      } else {
        throw Exception('googleCustomerLocationResponse Fail ');
      }
    }
  }
// Future<Uint8List> oderDistributorPrintResponse(String distributorComID) async {
  //   String todayDate = DateFormat("dd/MM/yyyy").format(DateTime.now());
  //   var bodyData = {
  //     "UserID": GetStorage().read('UserID'),
  //     "DistributorComID": distributorComID,
  //     "FormDate": todayDate,
  //   };
  //
  //   var response = await http.post(
  //     Uri.parse(Constant.API_PDF_URL),
  //     body: json.encode(bodyData),
  //     headers: {'Content-Type': 'application/json'},
  //   ).timeout(const Duration(seconds: 30));
  //
  //   if (kDebugMode) {
  //     print("oderDistributorPrintResponse: ${response.body}");
  //     print("📑oderDistributorPrintResponse Response headers: ${response.headers}");
  //     print("📌oderDistributorPrintResponse  Request Body Sent: ${json.encode(bodyData)}");
  //   }
  //
  //   if (response.statusCode == 200 && response.bodyBytes.isNotEmpty) {
  //     print("✅ Done generating PDF data");
  //     return response.bodyBytes;
  //   } else {
  //     throw Exception(
  //       "❌ Failed to load oderDistributorPrintResponse  document PDF: ${response.statusCode} - ${response.body}",
  //     );
  //   }
  // }
  // Future<Uint8List> oderDistributorPrintResponse(String distributorComID) async {
  //   // Format today's date as yyyy-MM-dd (or match your API requirement)
  //   String todayDate = DateFormat("dd/MM/yyyy").format(DateTime.now());
  //
  //   var bodyData = {
  //     "UserID": GetStorage().read('UserID'),
  //     "DistributorComID": distributorComID,
  //     "FormDate": todayDate, // ✅ added today's date
  //   };
  //
  //   var response = await http.post(
  //     Uri.parse(Constant.API_PDF_URL),
  //     body: json.encode(bodyData),
  //     headers: {
  //       'Content-Type': 'application/json',
  //     },
  //   ).timeout(const Duration(seconds: 10000));
  //
  //   if (kDebugMode) {
  //     print("getBitResponse: ${response.body}");
  //   }
  //
  //   if (response.statusCode == 200) {
  //     print("✅ Done generating PDF data");
  //     print("📄 Response body: ${response.body}");
  //     print("📑 Response headers: ${response.headers}");
  //     print("📌 Request Body Sent: ${json.encode(bodyData)}");
  //
  //     return response.bodyBytes;
  //   } else {
  //     throw Exception(
  //       "❌ Failed to load salesOrder document PDF: ${response.statusCode}",
  //     );
  //   }
  // }



  // Future<GetAllDiseaseModel> getAllDiseaseResponse(
  //    ) async {
  //   var QueryParams = {
  //     "Status": 1,
  //     "Start": 0,
  //     "Length": 100000,
  //   };
  //   var url = Uri.parse(Constant.GetAllDisease).replace(queryParameters: QueryParams);
  //   var response = await http.get(Uri.parse(Constant.GetAllDisease).replace(queryParameters: QueryParams),
  //       headers: {
  //         'Content-Type': 'application/json'
  //       }).timeout(const Duration(seconds: 10000));
  //
  //   if (kDebugMode) {
  //     print("getAllDiseaseResponse: ${response.body}");
  //     print("getAllDiseaseResponse: ${url}");
  //     print("getAllDiseaseResponse request_params -->${json.encode({
  //       "Status": 1,
  //       "Start": 0,
  //       "Length": 100000,
  //     })}");
  //   }
  //   final body = json.decode(response.body);
  //   if (response.statusCode == 200) {
  //     var user = GetAllDiseaseModel.fromJson(body);
  //
  //     return user;
  //   } else {
  //     if (body['error'] != null && body['error'].isNotEmpty) {
  //       var user = GetAllDiseaseModel.fromJson(body);
  //       return user;
  //     } else {
  //       throw Exception('getAllDisease Fail ');
  //     }
  //   }
  // }



  Future<GetAllDiseaseModel> getAllDiseaseResponse(String SearchKeyword) async {
    var QueryParams = {
      "SearchKeyword": SearchKeyword,
      "Status": "1",
      "Start": "0",
      "Length": "100000",
    };

    var url = Uri.parse(Constant.GetAllDisease)
        .replace(queryParameters: QueryParams);

    var response = await http.get(url, headers: {
      'Content-Type': 'application/json'
    }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getAllDiseaseResponse URL: $url");
      print("getAllDiseaseResponse BODY: ${response.body}");
    }

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return GetAllDiseaseModel.fromJson(body);
    } else {
      throw Exception('getAllDisease Fail');
    }
  }

  Future<DeleteDiseaseModel> deleteDiseaseResponse(
      String diseaseID,
      ) async {
    var response = await http.post(Uri.parse(Constant.DeleteDisease),
        body: json.encode({
          "diseaseID": diseaseID,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("deleteDiseaseResponse: ${response.body}");
      print("deleteDiseaseResponse: ${ json.encode({
        "diseaseID": diseaseID,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = DeleteDiseaseModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = DeleteDiseaseModel.fromJson(body);
        return user;
      } else {
        throw Exception('deleteDiseaseResponse Fail ');
      }
    }
  }
  Future<GetDiseaseByIDModel> viewDiseaseResponse(
      String DiseaseID) async {
    var QueryParams = {
      "DiseaseID": DiseaseID,
    };
    var url = Uri.parse(Constant.GetDiseaseByID).replace(queryParameters: QueryParams);
    var response = await http.get(Uri.parse(Constant.GetDiseaseByID).replace(queryParameters: QueryParams),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewDiseaseResponse: ${response.body}");
      print("viewDiseaseResponse: ${url}");
      print("viewDiseaseResponse request_params -->${json.encode({
        "DiseaseID": DiseaseID,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetDiseaseByIDModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetDiseaseByIDModel.fromJson(body);
        return user;
      } else {
        throw Exception('viewDiseaseResponse Fail ');
      }
    }
  }

  Future<AddDiseaseModel> addDiseaseEntryResponse(
      String diseaseID,
      String diseaseName,
      String remarks,
      String status,
      String createdBy,
    //  String createdDate,
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.AddDisease),
          body: json.encode({
            "diseaseID": diseaseID,
            "diseaseName": diseaseName,
            "remarks": remarks,
            "status": status,
            "createdBy": createdBy,
          //  "createdDate": createdDate,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("addDiseaseEntryResponse: ${json.encode({
          "diseaseID": diseaseID,
          "diseaseName": diseaseName,
          "remarks": remarks,
          "status": status,
          "createdBy": createdBy,
         // "createdDate": createdDate,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddDiseaseModel.fromJson(body);

        return user;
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
        var user = AddDiseaseModel.fromJson(body);
        return user;
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to load addDiseaseEntryResponse Fail: $e');
    }
  }


  Future<AddDiseaseModel> editDiseaseEntryResponse(
      String diseaseID,
      String diseaseName,
      String remarks,
      String status,
      String createdBy,
   //   String createdDate,
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.UpdateDisease),
          body: json.encode({
            "diseaseID": diseaseID,
            "diseaseName": diseaseName,
            "remarks": remarks,
            "status": status,
            "createdBy": createdBy,
          //  "createdDate": createdDate,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("editDiseaseEntryResponse: ${json.encode({
          "diseaseID": diseaseID,
          "diseaseName": diseaseName,
          "remarks": remarks,
          "status": status,
          "createdBy": createdBy,
         // "createdDate": createdDate,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddDiseaseModel.fromJson(body);

        return user;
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
        var user = AddDiseaseModel.fromJson(body);
        return user;
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to load editDiseaseEntryResponse Fail: $e');
    }
  }


  Future<GetAllPatientModel> getAllPatientResponse(
      String SearchKeyword
      ) async {
    var QueryParams = {
      "SearchKeyword": SearchKeyword,
      "Status": "1",
      "Start": "0",
      "Length": "100000",
    };

    var url = Uri.parse(Constant.GetAllPatient)
        .replace(queryParameters: QueryParams);

    var response = await http.get(url, headers: {
      'Content-Type': 'application/json'
    }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getAllPatientResponse URL: $url");
      print("getAllPatientResponse BODY: ${response.body}");
    }

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return GetAllPatientModel.fromJson(body);
    } else {
      throw Exception('getAllPatient Fail');
    }
  }

  Future<DeletePatientModel> deletePatientResponse(
      String patientID,
      ) async {
    var response = await http.post(Uri.parse(Constant.DeletePatient),
        body: json.encode({
          "patientID": patientID,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("deletePatientResponse: ${response.body}");
      print("deletePatientResponse: ${ json.encode({
        "patientID": patientID,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = DeletePatientModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = DeletePatientModel.fromJson(body);
        return user;
      } else {
        throw Exception('deletePatientResponse Fail ');
      }
    }
  }

  Future<GetPatientByIDModel> viewPatientResponse(
      String PatientID) async {
    var QueryParams = {
      "PatientID": PatientID,
    };
    var url = Uri.parse(Constant.GetPatientByID).replace(queryParameters: QueryParams);
    var response = await http.get(Uri.parse(Constant.GetPatientByID).replace(queryParameters: QueryParams),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewPatientResponse: ${response.body}");
      print("viewPatientResponse: ${url}");
      print("viewPatientResponse request_params -->${json.encode({
        "PatientID": PatientID,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetPatientByIDModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetPatientByIDModel.fromJson(body);
        return user;
      } else {
        throw Exception('viewPatientResponse Fail ');
      }
    }
  }

  Future<AddPatientModel> addPatientEntryResponse(
      String patientID,
      String patientName,
      String mobileNo,
      String email,
      String cityID,
      String stateID,
      String gender,
      String status,
      String createdBy,
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.AddPatient),
          body: json.encode({
            "patientID": patientID,
            "patientName": patientName,
            "mobileNo": mobileNo,
            "email": email,
            "cityID": cityID,
            "stateID": stateID,
            "gender": gender,
            "status": status,
            "createdBy": createdBy,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("addDiseaseEntryResponse: ${json.encode({
          "patientID": patientID,
          "patientName": patientName,
          "mobileNo": mobileNo,
          "email": email,
          "cityID": cityID,
          "stateID": stateID,
          "gender": gender,
          "status": status,
          "createdBy": createdBy,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddPatientModel.fromJson(body);

        return user;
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
        var user = AddPatientModel.fromJson(body);
        return user;
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to load addDiseaseEntryResponse Fail: $e');
    }
  }


  Future<AddPatientModel> editPatientEntryResponse(
      String patientID,
      String patientName,
      String mobileNo,
      String email,
      String cityID,
      String stateID,
      String gender,
      String status,
      String createdBy,
      //   String createdDate,
      ) async {
    try {
      var response = await http.post(Uri.parse(Constant.UpdatePatient),
          body: json.encode({
            "patientID": patientID,
            "patientName": patientName,
            "mobileNo": mobileNo,
            "email": email,
            "cityID": cityID,
            "stateID": stateID,
            "gender": gender,
            "status": status,
            "createdBy": createdBy,
            //  "createdDate": createdDate,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("editPatientEntryResponse: ${json.encode({
          "patientID": patientID,
          "patientName": patientName,
          "mobileNo": mobileNo,
          "cityID": cityID,
          "stateID": stateID,
          "gender": gender,
          "status": status,
          "createdBy": createdBy,
        })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddPatientModel.fromJson(body);

        return user;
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
        var user = AddPatientModel.fromJson(body);
        return user;
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to load editPatientEntryResponse Fail: $e');
    }
  }
  Future<GetAllLeadModel> getAllLeadResponse(
      String SearchKeyword,
      String LeadTodayDate,
      String OverDueDate,
      String FollowupDate,
      ) async {

    // Format today's date
    String todayDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    print("Formatted Today Date = $todayDate");

    var QueryParams = {
      "SearchKeyword": SearchKeyword,
      "Start": "0",
      "Length": "100000",

      if (GetStorage().read("date") == true)
        "LeadTodayDate": todayDate,

      if (GetStorage().read("follow_today") == true)
        "FollowupDate": todayDate,

      if (GetStorage().read("overDueDate") == true)
        "OverDueDate": todayDate,


    };

    var url = Uri.parse(Constant.GetAllLead)
        .replace(queryParameters: QueryParams);

    var response = await http.get(url, headers: {
      'Content-Type': 'application/json'
    }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getAllLeadResponse URL: $url");
      print("QueryParams ===>: $QueryParams");
    }

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return GetAllLeadModel.fromJson(body);
    } else {
      throw Exception('getAllLead Fail');
    }
  }

  // Future<GetAllLeadModel> getAllLeadResponse(
  //     String SearchKeyword,
  //     String LeadTodayDate,
  //     String OverDueDate,
  //     String FollowupDate,
  //     String TreatmentTodayDate,
  //
  //     ) async {
  //   Date = DateTime.now();
  //   DateController.text = DateFormat('dd-MM-yyyy').format(Date!);
  //   DateTime date =
  //   DateFormat('dd-MM-yyyy').parse(DateController.text.toString());
  //
  //   print("date + ${DateController.text}");
  //   var QueryParams = {
  //     "SearchKeyword": SearchKeyword,
  //     // "Status": "1",
  //     "Start": "0",
  //     "Length": "100000",
  //     if (GetStorage().read("date") == true) 'LeadTodayDate': LeadTodayDate,
  //     if (GetStorage().read("follow_today") == true)"FollowupDate": "${DateController.text.toString()}",
  //     if (GetStorage().read("overDueDate") == true)"OverDueDate": "${DateController.text.toString()}",
  //     if (GetStorage().read("treatmentTodayDate") == true)"TreatmentTodayDate": "${DateController.text.toString()}",
  //   };
  //
  //   var url = Uri.parse(Constant.GetAllLead)
  //       .replace(queryParameters: QueryParams);
  //
  //   var response = await http.get(url, headers: {
  //     'Content-Type': 'application/json'
  //   }).timeout(const Duration(seconds: 10000));
  //
  //   if (kDebugMode) {
  //     print("getAllLeadResponse URL: $url");
  //     print("getAllLeadResponse BODY: ${response.body}");
  //     print("getAllLeadResponse QueryParams: ${QueryParams}");
  //   }
  //
  //   final body = json.decode(response.body);
  //
  //   if (response.statusCode == 200) {
  //     return GetAllLeadModel.fromJson(body);
  //   } else {
  //     throw Exception('getAllLead Fail');
  //   }
  // }
  Future<AddLeadModel> addLeadResponse(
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
      //String OrderDetailsJson,
      ) async {
    var response = await http.post(Uri.parse(Constant.AddLead),
        body: json.encode({
        "LeadID":LeadID,
          "LeadNo":LeadNo,
          "LeadDate":LeadDate,
          "PatientName":PatientName,
          "MobileNo":MobileNo,
          "AltMobileNo":AltMobileNo,
          "Email":Email,
          "CityID":CityID == "" ? null : CityID,
          "StateID":StateID == "" ? null : StateID,
          "RefName":RefName,
          "RefNo":RefNo,
          "Status":Status,
          "City":City,
          "DateofBirth":DateofBirth,
          "CentreName":CentreName,
          "CreatedBy":CreatedBy,
          "LeadChilds":LeadChilds,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("addLeadResponse: ${json.encode({
        "LeadID":LeadID,
        "LeadNo":LeadNo,
        "LeadDate":LeadDate,
        "PatientName":PatientName,
        "MobileNo":MobileNo,
        "AltMobileNo":AltMobileNo,
        "Email":Email,
        "CityID":CityID == "" ? null : CityID,
        "StateID":StateID == "" ? null : StateID,
        "RefName":RefName,
        "RefNo":RefNo,
        "Status":Status,
        "City":City,
        "DateofBirth":DateofBirth,
        "CentreName":CentreName,
        "CreatedBy":CreatedBy,
        "LeadChilds":LeadChilds,
      })}");
      print("response : ${response.body}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddLeadModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddLeadModel.fromJson(body);
        return user;
      } else {
        throw Exception('addLeadResponse Fail ');
      }
    }
  }

  Future<AddLeadModel> editLeadResponse(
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
      ) async {
    var response = await http.post(Uri.parse(Constant.UpdateLead),
        body: json.encode({
          "LeadID":LeadID,
          "LeadNo":LeadNo,
          "LeadDate":LeadDate,
          "PatientName":PatientName,
          "MobileNo":MobileNo,
          "AltMobileNo":AltMobileNo,
          "Email":Email,
          "CityID": (CityID.isEmpty || CityID == "null") ? null : CityID,
          "StateID": (StateID.isEmpty || StateID == "null") ? null : StateID,
          //  "CityID":CityID == "" ? null : CityID,
      //    "StateID":StateID == "" ? null : StateID,
          "RefName":RefName,
          "RefNo":RefNo,
          "Status":Status,
          "City":City,
          "DateofBirth":DateofBirth,
          "CentreName":CentreName,
          "CreatedBy":CreatedBy,
          "LeadChilds":LeadChilds,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("editLeadResponse: ${json.encode({
        "LeadID":LeadID,
        "LeadNo":LeadNo,
        "LeadDate":LeadDate,
        "PatientName":PatientName,
        "MobileNo":MobileNo,
        "AltMobileNo":AltMobileNo,
        "Email":Email,
        "CityID": (CityID.isEmpty || CityID == "null") ? null : CityID,
        "StateID": (StateID.isEmpty || StateID == "null") ? null : StateID,

        // "CityID":CityID == "" ? null : CityID,
        // "StateID":StateID == "" ? null : StateID,
        "RefName":RefName,
        "RefNo":RefNo,
        "Status":Status,
        "City":City,
        "DateofBirth":DateofBirth,
        "CentreName":CentreName,
        "CreatedBy":CreatedBy,
        "LeadChilds":LeadChilds,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddLeadModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddLeadModel.fromJson(body);
        return user;
      } else {
        throw Exception('editLeadResponse Fail ');
      }
    }
  }

  Future<DeleteLeadModel> deleteLeadResponse(
      String leadID,
      ) async {
    var response = await http.post(Uri.parse(Constant.DeleteLead),
        body: json.encode({
          "leadID": leadID,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("deleteLeadResponse: ${response.body}");
      print("deleteLeadResponse: ${ json.encode({
        "leadID": leadID,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = DeleteLeadModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = DeleteLeadModel.fromJson(body);
        return user;
      } else {
        throw Exception('deleteLeadResponse Fail ');
      }
    }
  }

  Future<GetLeadByIDModel> viewLeadResponse(
      String LeadID) async {
    var QueryParams = {
      "LeadID": LeadID,
    };
    var url = Uri.parse(Constant.GetLeadByID).replace(queryParameters: QueryParams);
    var response = await http.get(Uri.parse(Constant.GetLeadByID).replace(queryParameters: QueryParams),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewLeadResponse: ${response.body}");
      print("viewLeadResponse: ${url}");
      print("viewLeadResponse request_params -->${json.encode({
        "LeadID": LeadID,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetLeadByIDModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetLeadByIDModel.fromJson(body);
        return user;
      } else {
        throw Exception('viewLead Fail ');
      }
    }
  }



  Future<GetAllTreatmentModel> getAllTreatmentResponse() async {
    var QueryParams = {
      // "Status": "1",
      "Start": "0",
      "Length": "100000",
    };

    var url = Uri.parse(Constant.GetAllTreatment)
        .replace(queryParameters: QueryParams);

    var response = await http.get(url, headers: {
      'Content-Type': 'application/json'
    }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getAllTreatmentResponse URL: $url");
      print("getAllTreatmentResponse BODY: ${response.body}");
    }

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return GetAllTreatmentModel.fromJson(body);
    } else {
      throw Exception('getAllTreatment Fail');
    }
  }

  Future<GetAllPatientTreatmentModel> getAllPatientTreatmentResponse(
      String SearchKeyword,
      String TreatmentTodayDate,
      ) async {
    String todayDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    print("Formatted Today Date = $todayDate");

    var QueryParams = {
      // "Status": "1",

      "SearchKeyword": SearchKeyword,
      if (GetStorage().read("treatmentTodayDate") == true)
        "TreatmentTodayDate": todayDate,
      "Start": "0",
      "Length": "100000",
      "TotalRecords": "100000",
    };

    var url = Uri.parse(Constant.GetAllPatientTreatment)
        .replace(queryParameters: QueryParams);

    var response = await http.get(url, headers: {
      'Content-Type': 'application/json'
    }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getAllPatientTreatmentResponse URL: $url");
      print("getAllPatientTreatmentResponse QueryParams: $QueryParams");
      print("getAllPatientTreatmentResponse BODY: ${response.body}");
    }

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return GetAllPatientTreatmentModel.fromJson(body);
    } else {
      throw Exception('getAllPatientTreatment Fail');
    }
  }
  Future<GetAllTermsModel> getAllTermsResponse() async {
    var QueryParams = {
      // "Status": "1",
      "Start": "0",
      "Length": "100000",
    };

    var url = Uri.parse(Constant.GetAllTerms)
        .replace(queryParameters: QueryParams);

    var response = await http.get(url, headers: {
      'Content-Type': 'application/json'
    }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getAllTermsResponse URL: $url");
      print("getAllTermsResponse BODY: ${response.body}");
    }

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return GetAllTermsModel.fromJson(body);
    } else {
      throw Exception('getAllTerms Fail');
    }
  }
  Future<GetAllPatientDropdownModel> getAllPatientDropdownResponse() async {
    // var QueryParams = {
    //   // "Status": "1",
    //   "Start": "0",
    //   "Length": "100000",
    // };

    var url = Uri.parse(Constant.GetAllPatientDropdown);

    var response = await http.get(url, headers: {
      'Content-Type': 'application/json'
    }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getAllPatientDropdownResponse URL: $url");
      print("getAllPatientDropdownResponse BODY: ${response.body}");
    }

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return GetAllPatientDropdownModel.fromJson(body);
    } else {
      throw Exception('getAllPatientDropdown Fail');
    }
  }
  Future<GetAllMobileNoModel> getAllMobileNoResponse(
      String PatientName) async {
    var QueryParams = {
      "PatientName": PatientName,
    };
    var url = Uri.parse(Constant.GetAllMobileNo).replace(queryParameters: QueryParams);
    var response = await http.get(Uri.parse(Constant.GetAllMobileNo).replace(queryParameters: QueryParams),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getAllMobileNoResponse: ${response.body}");
      print("getAllMobileNoResponse: ${url}");
      print("getAllMobileNoResponse request_params -->${json.encode({
        "PatientName": PatientName,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetAllMobileNoModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetAllMobileNoModel.fromJson(body);
        return user;
      } else {
        throw Exception('getAllMobileNo Fail ');
      }
    }
  }

  Future<GetLeadDataModel> getLeadDataResponse(
      String MobileNo) async {
    var QueryParams = {
      "MobileNo": MobileNo,
    };
    var url = Uri.parse(Constant.GetLeadData).replace(queryParameters: QueryParams);
    var response = await http.get(Uri.parse(Constant.GetLeadData).replace(queryParameters: QueryParams),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getLeadDataResponse: ${response.body}");
      print("getLeadDataResponse: ${url}");
      print("getLeadDataResponse request_params -->${json.encode({
        "MobileNo": MobileNo,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetLeadDataModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetLeadDataModel.fromJson(body);
        return user;
      } else {
        throw Exception('getLeadData Fail ');
      }
    }
  }

  Future<AddPatientTreatmentModel> addTreatmentResponse(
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
      ) async {
    var response = await http.post(Uri.parse(Constant.AddPatientTreatment),
        body: json.encode({
          "treatID":treatID,
          "patientName":patientName,
          "email":email,
          "mobileNo":mobileNo,
          // "cityID":cityID,
          "cityID":cityID == "" ? null : cityID,
          // "gender":gender,
          "gender":gender == "" ? null : gender,
          "age":age,
          "visitDate":visitDate,
          "createdBy":createdBy,
          "city":city,
          "dateofBirth":dateofBirth,
          "uniquePatientId":uniquePatientId,
          "patientID":patientID,
          "treatmentChilds":treatmentChilds,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout( Duration(seconds: 10000));

    if (kDebugMode) {
      print("addTreatmentResponse ==>: ${json.encode({
        "treatID":treatID,
        "patientName":patientName,
        "email":email,
        "mobileNo":mobileNo,
        // "cityID":cityID,
        "cityID":cityID == "" ? null : cityID,
        // "gender":gender,
        "gender":gender == "" ? null : gender,
        "age":age,
        "visitDate":visitDate,
        "createdBy":createdBy,
        "city":city,
        "dateofBirth":dateofBirth,
        "uniquePatientId":uniquePatientId,
        "patientID":patientID,
        "treatmentChilds":treatmentChilds,
      })}");
      print("addTreatmentResponse: ${json.encode({
        "treatmentChilds":treatmentChilds,
      })}");
      print("response : ${response.body}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddPatientTreatmentModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddPatientTreatmentModel.fromJson(body);
        return user;
      } else {
        throw Exception('addTreatmentResponse Fail ');
      }
    }
  }

  Future<AddPatientTreatmentModel> editTreatmentResponse(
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
      ) async {
    var response = await http.post(Uri.parse(Constant.UpdatePatientTreatment),
        body: json.encode({
          "treatID":treatID,
          "patientName":patientName,
          "email":email,
          "mobileNo":mobileNo,
          // "cityID":cityID,
          "cityID": (cityID.isEmpty || cityID == "null") ? null : cityID,
          // "gender":gender,
          "gender": (gender.isEmpty || gender == "null") ? null : gender,
          "age":age,
          "visitDate":visitDate,
          "createdBy":createdBy,
          "city":city,
          "dateofBirth":dateofBirth,
          "uniquePatientId":uniquePatientId,
          "patientID":patientID,
          "treatmentChilds":treatmentChilds,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("editTreatmentResponse: ${json.encode({
        "treatID":treatID,
        "patientName":patientName,
        "email":email,
        "mobileNo":mobileNo,
        // "cityID":cityID,
        "cityID": (cityID.isEmpty || cityID == "null") ? null : cityID,
        // "gender":gender,
        "gender": (gender.isEmpty || gender == "null") ? null : gender,
        "age":age,
        "visitDate":visitDate,
        "createdBy":createdBy,
        "city":city,
        "dateofBirth":dateofBirth,
        "uniquePatientId":uniquePatientId,
        "patientID":patientID,
        "treatmentChilds":treatmentChilds,
      })}");
      print("editTreatmentResponse: ${json.encode({
        "treatmentChilds":treatmentChilds,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddPatientTreatmentModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddPatientTreatmentModel.fromJson(body);
        return user;
      } else {
        throw Exception('editTreatment Fail ');
      }
    }
  }

  Future<DeletePatientTreatmentModel> deleteTreatmentResponse(
      String treatID,
      ) async {
    var response = await http.post(Uri.parse(Constant.DeletePatientTreatment),
        body: json.encode({
          "treatID": treatID,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("deleteTreatmentResponse: ${response.body}");
      print("deleteTreatmentResponse: ${ json.encode({
        "treatID": treatID,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = DeletePatientTreatmentModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = DeletePatientTreatmentModel.fromJson(body);
        return user;
      } else {
        throw Exception('deleteTreatment Fail ');
      }
    }
  }

  Future<GetPatientTreatmentByIDModel> viewTreatmentResponse(
      String TreatID) async {
    var QueryParams = {
      "TreatID": TreatID,
    };
    var url = Uri.parse(Constant.GetPatientTreatmentByID).replace(queryParameters: QueryParams);
    var response = await http.get(Uri.parse(Constant.GetPatientTreatmentByID).replace(queryParameters: QueryParams),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewTreatmentResponse: ${response.body}");
      print("viewTreatmentResponse: ${url}");
      print("viewTreatmentResponse request_params -->${json.encode({
        "TreatID": TreatID,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetPatientTreatmentByIDModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetPatientTreatmentByIDModel.fromJson(body);
        return user;
      } else {
        throw Exception('viewTreatment Fail ');
      }
    }
  }

  // Future<PatientTreatmentImgUploadModel> treatmentImage(File? data) async {
  //   Uint8List? binaryImage = await data!.readAsBytes();
  //
  //   try {
  //     var headers = {
  //       'Content-Type': 'image/jpg',
  //       'Accept': '*/*',
  //       'Content-Length': binaryImage.length.toString(),
  //       'Connection': 'keep-alive',
  //     };
  //
  //     var response = await http.post(
  //         Uri.parse(
  //             "${Constant.PatientTreatmentimgUpload}/${GetStorage().read('UserID')}"),
  //         headers: headers,
  //         body: binaryImage);
  //
  //     print("treatmentImage data path + ${path.basename(data.path)}");
  //
  //     final Map<String, dynamic> body = json.decode(response.body);
  //
  //     if (response.statusCode == 200) {
  //       var user = PatientTreatmentImgUploadModel.fromJson(body);
  //       print("treatmentImage + ${body}");
  //       return user;
  //     } else {
  //       if (body['error'] != null && body['error'].isNotEmpty) {
  //         var user = PatientTreatmentImgUploadModel.fromJson(body);
  //         return user;
  //       } else {
  //         throw Exception('treatmentImage Image fail');
  //       }
  //     }
  //   } catch (e) {
  //     throw Exception(e);
  //   }
  // }
  Future<PatientTreatmentImgUploadModel> treatmentImage(
      File? data, String? treatmentChildId) async {
    Uint8List? binaryImage = await data!.readAsBytes();

    try {
      var headers = {
        'Content-Type': 'image/jpg',
        'Accept': '*/*',
        'Content-Length': binaryImage.length.toString(),
        'Connection': 'keep-alive',
      };

      var response = await http.post(
          Uri.parse("${Constant.PatientTreatmentimgUpload}/${treatmentChildId}"),
          headers: headers,
          body: binaryImage);

      print("treatmentImagedata path + ${path.basename(data.path)}");
      print(" treatmentImage url + ${Constant.PatientTreatmentimgUpload}/${treatmentChildId}");

      final Map<String, dynamic> body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = PatientTreatmentImgUploadModel.fromJson(body);
        print("treatmentImage response + ${body}");
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = PatientTreatmentImgUploadModel.fromJson(body);
          return user;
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
          var user = PatientTreatmentImgUploadModel.fromJson(body);
          return user;
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("treatmentImage Error: $e");
      }
      throw Exception(e);
    }
  }

  Future<CityListModel> getCityListForTreatmentResponse() async {
    var Url = Uri.parse(Constant.CITY_LIST);
    var response = await http.get(Uri.parse(Constant.CITY_LIST),
        // body: json.encode({"StateID": StateID}),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("cityListResponse: ${response.body}");
      print("cityListResponse: ${Url}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = CityListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = CityListModel.fromJson(body);
          return user;
        } else {
          throw Exception('city List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<DeleteLeadFollowUpModel> deleteFollowUpLeadResponse(
      String leadFollowUpID,
      ) async {
    var response = await http.post(Uri.parse(Constant.DeleteLeadFollowUp),
        body: json.encode({
          "leadFollowUpID": leadFollowUpID,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("deleteLeadResponse: ${response.body}");
      print("deleteLeadResponse: ${ json.encode({
        "leadFollowUpID": leadFollowUpID,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = DeleteLeadFollowUpModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = DeleteLeadFollowUpModel.fromJson(body);
        return user;
      } else {
        throw Exception('deleteLeadResponse Fail ');
      }
    }
  }
  Future<GetLeadFollowUpByIdModel> viewFollowUpLeadResponse(
      String LeadFollowUpId) async {
    var QueryParams = {
      "LeadFollowUpId": LeadFollowUpId,
    };
    var url = Uri.parse(Constant.GetLeadFollowUpById).replace(queryParameters: QueryParams);
    var response = await http.get(Uri.parse(Constant.GetLeadFollowUpById).replace(queryParameters: QueryParams),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewFollowUpLeadResponse: ${response.body}");
      print("viewFollowUpLeadResponse: ${url}");
      print("viewFollowUpLeadResponse request_params -->${json.encode({
        "LeadFollowUpId": LeadFollowUpId,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetLeadFollowUpByIdModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetLeadFollowUpByIdModel.fromJson(body);
        return user;
      } else {
        throw Exception('viewFollowUpLead Fail ');
      }
    }
  }


  Future<AddTreatmentFollowUpsModel> addTreatmentFollowUpResponse(
      String treatmentFollowupID,
      String treatID,
      String treatmentChildID,
      String patientName,
      String personName,
      String crBy,
      String status,
      String followUpNo,
      List<Map<String, dynamic>> followupFileChilds,
      ) async {
    var response = await http.post(Uri.parse(Constant.AddTreatmentFollowUps),
        body: json.encode({
          "treatmentFollowupID": treatmentFollowupID,
          "treatID": treatID,
          "treatmentChildID": treatmentChildID,
          "patientName": patientName,
          "personName": personName,
          "crBy": crBy,
          "status": status,
          "followUpNo": followUpNo,
          "followupFileChilds": followupFileChilds,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("add Treatment FollowUp Response: ${response.body}");
      print("add Treatment FollowUp Response: ${json.encode({
        "treatmentFollowupID": treatmentFollowupID,
        "treatID": treatID,
        "treatmentChildID": treatmentChildID,
        "patientName": patientName,
        "personName": personName,
        "crBy": crBy,
        "status": status,
        "followUpNo": followUpNo,
        "followupFileChilds": followupFileChilds,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddTreatmentFollowUpsModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddTreatmentFollowUpsModel.fromJson(body);

        return user;
      } else {
        throw Exception('add Treatment FollowUp Fail ');
      }
    }
  }

  Future<UpdateTreatmentFollowUpsModel> editTreatmentFollowUpResponse(
      String treatmentFollowupID,
      String treatID,
      String treatmentChildID,
      String patientName,
      String personName,
      String crBy,
      String status,
      String followUpNo,
      List<Map<String, dynamic>> followupFileChilds,
      ) async {
    var response = await http.post(Uri.parse(Constant.UpdateTreatmentFollowUps),
        body: json.encode({
          "treatmentFollowupID": treatmentFollowupID,
          "treatID": treatID,
          "treatmentChildID": treatmentChildID,
          "patientName": patientName,
          "personName": personName,
          "crBy": crBy,
          "status": status,
          "followUpNo": followUpNo,
          "followupFileChilds": followupFileChilds,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("edit Treatment FollowUp Response: ${response.body}");
      print("Edit Treatment Follow List Response: ${json.encode({
        "treatmentFollowupID": treatmentFollowupID,
        "treatID": treatID,
        "treatmentChildID": treatmentChildID,
        "patientName": patientName,
        "personName": personName,
        "crBy": crBy,
        "status": status,
        "followUpNo": followUpNo,
        "followupFileChilds": followupFileChilds,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = UpdateTreatmentFollowUpsModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = UpdateTreatmentFollowUpsModel.fromJson(body);
        return user;
      } else {
        throw Exception('Edit Treatment Follow Fail');
      }
    }
  }

  Future<GetAllTreatmentFollowUpsModel> treatmentFollowUpListResponse(String TreatID,String Status ) async {
    var QueryParams = {
      "TreatID": TreatID,
      "Status": Status,
      "Start": "0",
      "Length": "100000",
    };
    var Url = Uri.parse(Constant.GetAllTreatmentFollowUps).replace(queryParameters: QueryParams);
    var response = await http.get(Uri.parse(Constant.GetAllTreatmentFollowUps).replace(queryParameters: QueryParams),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("treatment FollowUp List Response: ${response.body}");
      print("treatment FollowUp List Response QueryParams : ${QueryParams}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetAllTreatmentFollowUpsModel.fromJson(body);
      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetAllTreatmentFollowUpsModel.fromJson(body);
        return user;
      } else {
        throw Exception('FollowUp List  Fail ');
      }
    }
  }
  Future<GetTreatmentFollowUpsByIDModel> viewTreatmentFollowUpResponse(String TreatmentFollowupID ) async {
    var QueryParams = {
      "TreatmentFollowupID": TreatmentFollowupID,
    };
    var Url = Uri.parse(Constant.GetTreatmentFollowUpsByID).replace(queryParameters: QueryParams);
    var response = await http.get(Uri.parse(Constant.GetTreatmentFollowUpsByID).replace(queryParameters: QueryParams),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewTreatmentFollowUpResponse: ${response.body}");
      print("viewTreatmentFollowUpResponse QueryParams : ${QueryParams}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetTreatmentFollowUpsByIDModel.fromJson(body);
      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetTreatmentFollowUpsByIDModel.fromJson(body);
        return user;
      } else {
        throw Exception('view Treatment FollowUp Response List  Fail ');
      }
    }
  }
  Future<DeleteTreatmentFollowUpsModel> deleteTreatmentFollowUpResponse(
      String treatmentFollowupID,
      ) async {
    var response = await http.post(Uri.parse(Constant.DeleteTreatmentFollowUps),
        body: json.encode({
          "treatmentFollowupID": treatmentFollowupID,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("deleteTreatmentFollowUpResponse: ${response.body}");
      print("deleteTreatmentFollowUpResponse: ${ json.encode({
        "treatmentFollowupID": treatmentFollowupID,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = DeleteTreatmentFollowUpsModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = DeleteTreatmentFollowUpsModel.fromJson(body);
        return user;
      } else {
        throw Exception('deleteTreatmentFollowUpResponse Fail ');
      }
    }
  }

  Future<GetTreatmentFollowUpsDataModel> getTreatmentFollowUpsDataResponse(
      String TreatID) async {
    var QueryParams = {
      "TreatID": TreatID,
    };
    var url = Uri.parse(Constant.GetTreatmentFollowUpsData).replace(queryParameters: QueryParams);
    var response = await http.get(Uri.parse(Constant.GetTreatmentFollowUpsData).replace(queryParameters: QueryParams),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("get Treatment FollowUps Data Response: ${response.body}");
      print("get Treatment FollowUps Data Response: ${url}");
      print("get Treatment FollowUps Data Response request_params -->${json.encode({
        "TreatID": TreatID,
      })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetTreatmentFollowUpsDataModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetTreatmentFollowUpsDataModel.fromJson(body);
        return user;
      } else {
        throw Exception('getTreatmentFollowUpsDataResponse Fail ');
      }
    }
  }

}
