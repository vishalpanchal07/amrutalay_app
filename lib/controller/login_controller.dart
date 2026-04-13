import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../model/change_password_model.dart';
import '../model/get_profile_model.dart';
import '../model/login_model.dart';
import '../model/user_profile_details_model.dart';
import '../model/user_profile_image_model.dart';
import '../model/user_profile_model.dart';
import '../ui/dashboard/dashbaord_screen.dart';

class UserLoginController extends GetxController {
  RxList<LoginModel> userLoginModel = <LoginModel>[].obs;
  late Future<LoginModel> userLoginObs;

  RxList<UserProfileModel> userProfileModel = <UserProfileModel>[].obs;
  late Future<UserProfileModel> userProfileObs;

  RxList<GetProfileModel> getUserProfileModel = <GetProfileModel>[].obs;
  late Future<GetProfileModel> getUserProfileObs;

  RxList<AddUserProfileImageModel> userProfileImageModel =
      <AddUserProfileImageModel>[].obs;
  late Future<AddUserProfileImageModel> userProfileImageObs;

  late Future<ChangePasswordModel> changePasswordObs;

  TextEditingController nameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController dateofBirthController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController userEmailController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();

  DateTime? dateOfBirthDate = DateTime.now();

  File? selectFile;
  String image = "";

  var isLoading = false.obs;
  var isLoading1 = false.obs;

  TextEditingController passwordController = TextEditingController();
  TextEditingController userNameController = TextEditingController();
  bool passwordVisible = false;

  TextEditingController currentPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();

  bool PassWordVisible = false;
  bool CpassWordVisible = false;
  bool NpassWordVisible = false;

  String? userID;
  String? userType;

  void userLoginCall(String UserName, String Password) {
    isLoading(true);
    userLoginObs = APICall().loginResponse(
      UserName,
      Password,
    );
    userLoginObs.then((value) {
      userLoginModel.add(value);
      isLoading(false);
      update();
      if (value.data!.status.toString() == "200") {
        userID = value.data!.userID.toString();
      //  userType = value.data!.userType.toString();
        GetStorage().write('UserID', userID);

        GetStorage().write('UserType', userType);
        GetStorage().write('name', value.data!.userName);

        print("GetStorage().read('UserID') +${GetStorage().read('UserID')}");

        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.green);

        Get.offAll(DashBoardScreen());
      } else if (value.data!.status.toString() == "201") {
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

  void ChangePasswordCall(
      String OldPassword, String NewPassword, String ConfirmPassword) {
    isLoading(true);
    changePasswordObs = APICall()
        .changePasswordResponse(OldPassword, NewPassword, ConfirmPassword);
    changePasswordObs.then((value) {
      isLoading(false);
      update();
      if (value.status == 200) {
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
            backgroundColor: Colors.green);
        Get.offAll(DashBoardScreen());
      } else  if (value.status == 201){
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

  void profileImageCall(
    File? data,
  ) {
    isLoading1(true);
    userProfileImageObs = APICall().userProfileImage(data);
    userProfileImageObs.then((value) {
      userProfileImageModel.clear();

      userProfileImageModel.add(value);
      isLoading1(false);
      update();
      if (value.status == 200) {
        getUserProfileCall();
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
        Get.to(DashBoardScreen());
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

  void updateUserProfileCall(UserProfileDetailsModel userProfileDetailsModel) {
    isLoading1(true);
    userProfileObs = APICall().updateProfileResponse(
      userProfileDetailsModel.Name!,
      userProfileDetailsModel.LastName!,
      userProfileDetailsModel.MobileNo!,
      userProfileDetailsModel.UserEmail!,
      // userProfileDetailsModel.BirthDate!,
      // userProfileDetailsModel.Address!,
      // userProfileDetailsModel.Pincode!,
    );
    userProfileObs.then((value) {
      userProfileModel.clear();
      userProfileModel.add(value);
      isLoading1(false);
      update();
      if (value.status == 200) {
        if (selectFile != null) {
          profileImageCall(userProfileDetailsModel.SelectFile!);
        } else {
          getUserProfileCall();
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
          Get.off(DashBoardScreen());
        }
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
      }
    });
  }

  void getUserProfileCall() {
    isLoading1(true);
    getUserProfileObs = APICall().getProfileResponse();
    getUserProfileObs.then((value) {
      getUserProfileModel.clear();
      getUserProfileModel.add(value);
      isLoading1(false);
      update();
      if (value.status == 200) {
        // if (value.data![0].birthDate.toString().isNotEmpty) {
        //   String date = value.data![0].birthDate.toString();
        //   List<String> dateTimeParts1 = date.split('T');
        //   String dateOnly1 = dateTimeParts1[0];
        //   dateofBirthController.text = DateFormat('dd/MM/yyyy')
        //       .format(DateFormat('dd/MM/yyyy').parse(dateOnly1));
        //   dateOfBirthDate =
        //       DateFormat('dd/MM/yyyy').parse(dateofBirthController.text);
        // } else {}

        nameController.text = value.data![0].firstName.toString();
        mobileNoController.text = value.data![0].mobileNo.toString();
        emailController.text = value.data![0].email.toString();
        lastNameController.text = value.data![0].lastName.toString();

        // addressController.text = value.data![0].address.toString();
        // pinCodeController.text = value.data![0].pincode.toString();
        image = value.data![0].image.toString();
        GetStorage().write("image", image);
      } else if (value.status == 201) {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    });
  }
}
