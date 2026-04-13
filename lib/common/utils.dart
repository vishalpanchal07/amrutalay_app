import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../ui/authitication/login_screen.dart';
import 'app_colors.dart';
import 'app_font_size.dart';

class Utils {


  Future<bool> showExitPopup(BuildContext context) async {
    bool exitConfirmed = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Exit App',
          style: TextStyle(
            fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appTitleHeaderTextSize,
            fontFamily: "Sans",
            color: AppColors.black,
          ),
        ),
        content: Text(
          'Do you want to exit the App?',
          style: TextStyle(
            fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize,
            fontFamily: "Sans",
            color: AppColors.dash_1,
          ),
        ),
        actions: [
          Container(
            width: MediaQuery.sizeOf(context).width / 5,
            height: MediaQuery.sizeOf(context).width / 10,
            decoration: BoxDecoration(
              color: AppColors.dash_1,
              borderRadius: BorderRadius.circular(MediaQuery.sizeOf(context).width / 30),
            ),
            child: TextButton(
              onPressed: () async {
                Navigator.of(context).pop(true);
              },
              child: Text(
                "Yes",
                style: TextStyle(
                  color: AppColors.white,
                  fontFamily: "roboto",
                  fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize,
                ),
              ),
            ),
          ),
          Container(
            width: MediaQuery.sizeOf(context).width / 5,
            height: MediaQuery.sizeOf(context).width / 10,
            decoration: BoxDecoration(
              color: AppColors.dash_1,
              borderRadius: BorderRadius.circular(MediaQuery.sizeOf(context).width / 30),
            ),
            child: TextButton(
              onPressed: () async {
                Navigator.of(context).pop(false);
              },
              child: Text(
                "No",
                style: TextStyle(
                  color: AppColors.white,
                  fontFamily: "roboto",
                  fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize,
                ),
              ),
            ),
          ),
        ],
      ),
    );

    if (exitConfirmed == true) {
      // Close all previous screens
      Navigator.of(context).popUntil((route) => route.isFirst);
    }

    return exitConfirmed ?? false;
  }

  void showLogOutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final bottomSheetContext = context;
        return AlertDialog(
          title: Text("Alert",
              style: TextStyle(
                color: AppColors.black,
                fontWeight: FontWeight.bold,
                fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize,
                fontFamily: "roboto",
              )
          ),
          content: Text("Are you sure you want to logout?",
              style: TextStyle(
                color: AppColors.grey,
                fontWeight: FontWeight.bold,
                fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize1,
                fontFamily: "roboto",
              )),
          actions: [
            Container(
              width: MediaQuery.sizeOf(context).width / 5,
              height: MediaQuery.sizeOf(context).width / 10,
              decoration: BoxDecoration(
                color: AppColors.dash_1,
                borderRadius: BorderRadius.circular(MediaQuery.sizeOf(context).width / 30),
              ),
              child: TextButton(
                onPressed: () async {
                  Navigator.of(bottomSheetContext).pop();
                  GetStorage().erase();
                   Get.offAll(LoginScreen());
                },
                child: Text(
                  "Yes",
                  style: TextStyle(
                    color: AppColors.white,
                    fontFamily: "roboto",
                    fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize,
                  ),
                ),
              ),
            ),
            Container(
              width: MediaQuery.sizeOf(context).width / 5,
              height: MediaQuery.sizeOf(context).width / 10,
              decoration: BoxDecoration(
                color: AppColors.dash_1,
                borderRadius: BorderRadius.circular(MediaQuery.sizeOf(context).width / 30),
              ),
              child: TextButton(
                onPressed: () async {
                  Navigator.of(context).pop();
                },
                child: Text(
                  "No",
                  style: TextStyle(
                    color: AppColors.white,
                    fontFamily: "roboto",
                    fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
  // void showLogOutDialog(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       final bottomSheetContext = context;
  //       return AlertDialog(
  //         title: Text(
  //           "Alert",
  //           style: TextStyle(
  //             color: AppColors.black,
  //             fontWeight: FontWeight.bold,
  //             fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize,
  //             fontFamily: "roboto",
  //           ),
  //         ),
  //         content: Text(
  //           "Are you sure you want to logout?",
  //           style: TextStyle(
  //             color: AppColors.grey,
  //             fontWeight: FontWeight.bold,
  //             fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize1,
  //             fontFamily: "roboto",
  //           ),
  //         ),
  //         actions: [
  //           Container(
  //             width: MediaQuery.sizeOf(context).width / 5,
  //             height: MediaQuery.sizeOf(context).width / 10,
  //             decoration: BoxDecoration(
  //               color: AppColors.dash_1,
  //               borderRadius: BorderRadius.circular(MediaQuery.sizeOf(context).width / 30),
  //             ),
  //             child: TextButton(
  //               onPressed: () async {
  //                 // final VisitController visitController = Get.find<VisitController>();
  //                 // //VisitController visitController = Get.put(VisitController());
  //                 // visitController.onLogout(); // Validate and save visit states
  //                 // Selectively clear non-visit-related keys
  //                 GetStorage().remove('authToken');
  //                 GetStorage().remove('CustomerID');
  //                 GetStorage().remove('ManagerUserID');
  //                 GetStorage().remove('selectedBit');
  //                 GetStorage().remove('BitID');
  //                 Navigator.of(bottomSheetContext).pop();
  //                 Get.offAll(() => LoginScreen());
  //               },
  //               child: Text(
  //                 "Yes",
  //                 style: TextStyle(
  //                   color: AppColors.white,
  //                   fontFamily: "roboto",
  //                   fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize,
  //                 ),
  //               ),
  //             ),
  //           ),
  //           Container(
  //             width: MediaQuery.sizeOf(context).width / 5,
  //             height: MediaQuery.sizeOf(context).width / 10,
  //             decoration: BoxDecoration(
  //               color: AppColors.dash_1,
  //               borderRadius: BorderRadius.circular(MediaQuery.sizeOf(context).width / 30),
  //             ),
  //             child: TextButton(
  //               onPressed: () async {
  //                 Navigator.of(context).pop();
  //               },
  //               child: Text(
  //                 "No",
  //                 style: TextStyle(
  //                   color: AppColors.white,
  //                   fontFamily: "roboto",
  //                   fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize,
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }

  String getFinancialYear() {
    final now = DateTime.now();
    final year = now.year;
    final month = now.month;
    int startYear;
    int endYear;

    if (month >= 4) {
      // If the current month is April or later, the financial year starts this year
      startYear = year;
      endYear = year + 1;
    } else {
      // If the current month is before April, the financial year started last year
      startYear = year - 1;
      endYear = year;
    }

    // Format as YYYYYY (full startYear and last two digits of endYear)
    final endYearShort = endYear % 100;
    return '${startYear.toString()}${endYearShort.toString().padLeft(2, '0')}';
  }

  void showDeleteDialog({
    required BuildContext context,
    required String id,
    required VoidCallback onYesPressed,
    required VoidCallback onNoPressed,
    required String name,
  }) {
    Get.defaultDialog(
      title: "Delete ${name}",
      middleText: "Are you sure you want to delete this ${name}",
      actions: [

        Container(
          width: MediaQuery.sizeOf(context).width / 5,
          height: MediaQuery.sizeOf(context).width / 10,
          decoration: BoxDecoration(
            color: AppColors.dash_1,
            borderRadius: BorderRadius.circular(
                MediaQuery.sizeOf(context).width / 30),
          ),
          child: TextButton(
            onPressed: onYesPressed,
            child: Text(
              "Yes",
              style: TextStyle(
                color: AppColors.white,
                fontFamily: "roboto",
                fontSize: MediaQuery.sizeOf(context).width /
                    AppFontsSize.appRegularTextSize,
              ),
            ),
          ),
        ),
        Container(
          width: MediaQuery.sizeOf(context).width / 5,
          height: MediaQuery.sizeOf(context).width / 10,
          decoration: BoxDecoration(
            color: AppColors.dash_1,
            borderRadius: BorderRadius.circular(
                MediaQuery.sizeOf(context).width / 30),
          ),
          child: TextButton(
            onPressed:onNoPressed,
            child: Text(
              "No",
              style: TextStyle(
                color: AppColors.white,
                fontFamily: "roboto",
                fontSize: MediaQuery.sizeOf(context).width /
                    AppFontsSize.appRegularTextSize,
              ),
            ),
          ),
        ),


      ],
    );
  }

  Widget buildLabel(String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          text,
          style: TextStyle(
            color: AppColors.black,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
            fontSize: Get.width / AppFontsSize.appRegularTextSize,
            fontFamily: "roboto",
          ),
        ),
      ],
    );
  }

  Widget buildTextField({
    required TextEditingController controller,
    GestureTapCallback? onTap,
    required String hintText,
    bool readOnly = false,
    final ValueChanged<String>? onChanged,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter> inputFormatters = const [],
    bool obscureText = false,
    bool passwordVisible = false,
    VoidCallback? onSuffixIconTap,
    FocusNode? focusNode,
    Function(String)? onSubmitted,
    textInputAction
  }) {
    return TextFormField(
      autofocus: true,
      controller: controller,
      onChanged: onChanged,
      readOnly: readOnly,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      onTap: onTap,
      focusNode: focusNode,
      onFieldSubmitted: onSubmitted,
      obscureText: obscureText,
      decoration: InputDecoration(
        fillColor: Colors.white,
        filled: true,
        hintText: hintText,
        suffixIcon: obscureText
            ? GestureDetector(
          onTap: onSuffixIconTap,
          child: Padding(
            padding: EdgeInsets.only(right: Get.width / 18),
            child: SizedBox(
              height: Get.width / 28,
              width: Get.width / 28,
              child: passwordVisible
                  ? Icon(
                Icons.visibility_sharp,
                color: AppColors.appColor,
              )
                  : Icon(
                Icons.visibility_off,
                color: AppColors.appColor,
              ),
            ),
          ),
        )
            : null, // Hide the suffixIcon if it's not a password field
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.circular(Get.width / 28),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 1, color: Colors.transparent),
          borderRadius: BorderRadius.circular(Get.width / 28),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.circular(Get.width / 28),
        ),
        hintStyle: TextStyle(
          color: AppColors.grey,
          fontFamily: "roboto",
          letterSpacing: 1.0,
          fontSize: Get.width / AppFontsSize.appRegularTextSize,
        ),
      ),
    );
  }


}
