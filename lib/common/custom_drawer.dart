import 'package:amrutalay/common/utils.dart';
import 'package:amrutalay/ui/disease/diseaseList_Screen.dart';
import 'package:amrutalay/ui/lead/leadList_Screen.dart';
import 'package:amrutalay/ui/patient/patientList_Screen.dart';
import 'package:amrutalay/ui/treatment/treatmentList_Screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../controller/login_controller.dart';
import '../map/employee_list_screen.dart';
import '../map/google_map_screen.dart';
import '../ui/authitication/change_password_screen.dart';
import '../ui/customer/customer_list_screen.dart';
import '../ui/dashboard/dashbaord_screen.dart';
import '../ui/user_profile/user_profile_screen.dart';
import 'app_colors.dart';
import 'app_font_size.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({Key? key}) : super(key: key);

  @override
  _CustomDrawerState createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  UserLoginController _userLoginController = Get.put(UserLoginController());

  Utils utils = Utils();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    SchedulerBinding.instance.scheduleFrameCallback((_) {
      _userLoginController.getUserProfileCall();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            child: ListTileTheme(
              textColor: Colors.black,
              iconColor: Colors.white,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                // padding: EdgeInsets.zero,
                children: [
                  GetStorage().read("image") == "" ||
                          GetStorage().read("image") == null
                      ? GestureDetector(
                          onTap: () {
                            Get.to(UserProfileScreen());
                          },
                          child: Stack(
                            children: [
                              Container(
                                margin: EdgeInsets.only(top: Get.width / 20),
                                child: Image.asset(
                                  'assets/images/logo.png',
                                  height: Get.width / 3.5,
                                ),
                              ),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: CircleAvatar(
                                  radius: 18.0,
                                  backgroundColor: AppColors.appColor,
                                  child: Icon(
                                    size: Get.width / 22,
                                    Icons.edit,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : GestureDetector(
                          onTap: () {
                            //  Navigate to the profile screen
                            Get.to(UserProfileScreen());
                          },
                          child: Stack(
                            children: [
                              CircleAvatar(
                                radius: 50.0,
                                backgroundImage: NetworkImage(
                                  GetStorage().read("image"),
                                ),
                              ),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: CircleAvatar(
                                  radius: 18.0,
                                  backgroundColor: AppColors.appColor,
                                  child: Icon(
                                    size: Get.width / 22,
                                    Icons.edit,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                  SizedBox(
                    height: Get.width / 28,
                  ),
                  Container(
                    child: Text(
                      "${GetStorage().read('name')}",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: "roboto",
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                          fontSize: Get.width / AppFontsSize.appHeaderTextSize),
                    ),
                  ),
                  SizedBox(
                    height: Get.width / 28,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(DashBoardScreen());
                    },
                    child: Container(
                      decoration: BoxDecoration(color: AppColors.appColor),
                      padding: EdgeInsets.all(Get.width / 35),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.home,
                            color: AppColors.white,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'Home',
                            style: TextStyle(
                              color: AppColors.white,
                              fontFamily: "roboto",
                              fontSize:
                                  Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  ExpansionTile(
                    leading: Icon(Icons.menu, color: AppColors.black),
                    title: Text(
                      'Master',
                      style: TextStyle(
                        color: AppColors.black,
                        fontFamily: "roboto",
                        fontSize: Get.width / AppFontsSize.appRegularTextSize,
                      ),
                    ),
                    children: [
                      // DISEASE
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                          Get.to(diseaseListScreem());
                        },
                        child: Container(
                          padding: EdgeInsets.all(Get.width / 45),
                          child: Row(
                            children: [
                              SizedBox(width: Get.width / 12),
                              Icon(Icons.people, color: AppColors.black),
                              SizedBox(width: Get.width / 28),
                              Text(
                                'Disease',
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontFamily: "roboto",
                                  fontSize: Get.width / AppFontsSize.appRegularTextSize,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Divider(color: AppColors.grey, thickness: 0.5),

                      // PATIENT
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                          Get.to(patientListScreen());
                        },
                        child: Container(
                          padding: EdgeInsets.all(Get.width / 45),
                          child: Row(
                            children: [
                              SizedBox(width: Get.width / 12),
                              Icon(Icons.person, color: AppColors.black),
                              SizedBox(width: Get.width / 28),
                              Text(
                                'Patient',
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontFamily: "roboto",
                                  fontSize: Get.width / AppFontsSize.appRegularTextSize,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Divider(color: AppColors.grey, thickness: 0.5),

                      // LEAD
               
                    ],
                  ),
                  ExpansionTile(
                    leading: Icon(Icons.menu, color: AppColors.black),
                      title: Text("Transaction"),
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        Get.to(leadListScreen());
                      },
                      child: Container(
                        padding: EdgeInsets.all(Get.width / 45),
                        child: Row(
                          children: [
                            SizedBox(width: Get.width / 12),
                            Icon(Icons.leaderboard, color: AppColors.black),
                            SizedBox(width: Get.width / 28),
                            Text(
                              'Lead',
                              style: TextStyle(
                                color: AppColors.black,
                                fontFamily: "roboto",
                                fontSize: Get.width / 22,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Divider(color: AppColors.grey, thickness: 0.5),

                    // TREATMENT
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        Get.to(treatmentListScreen());
                      },
                      child: Container(
                        padding: EdgeInsets.all(Get.width / 45),
                        child: Row(
                          children: [
                            SizedBox(width: Get.width / 12),
                            Icon(Icons.my_library_add_outlined, color: AppColors.black),
                            SizedBox(width: Get.width / 28),
                            Text(
                              'Treatment',
                              style: TextStyle(
                                color: AppColors.black,
                                fontFamily: "roboto",
                                fontSize: Get.width / AppFontsSize.appRegularTextSize,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Divider(color: AppColors.grey, thickness: 0.5),
                  ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.offAll(ChangePasswordScreen());
                    },
                    child: Container(
                      padding: EdgeInsets.all(Get.width / 45),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.password,
                            color: AppColors.black,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'Change Password',
                            style: TextStyle(
                              color: AppColors.black,
                              fontFamily: "roboto",
                              fontSize:
                                  Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: AppColors.grey,
                    thickness: 0.5,
                  ),
                  GestureDetector(
                    onTap: () {
                      utils.showLogOutDialog(context);
                    },
                    child: Container(
                      padding: EdgeInsets.all(Get.width / 45),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.logout,
                            color: AppColors.black,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'LogOut',
                            style: TextStyle(
                              color: AppColors.black,
                              fontFamily: "roboto",
                              fontSize:
                                  Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: AppColors.grey,
                    thickness: 0.5,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
