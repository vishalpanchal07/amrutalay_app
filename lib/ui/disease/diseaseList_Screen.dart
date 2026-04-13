import 'package:amrutalay/controller/disease_Controller.dart';
import 'package:amrutalay/ui/disease/add_Disease.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../dashboard/dashbaord_screen.dart';

class diseaseListScreem extends StatefulWidget {
  const diseaseListScreem({super.key});

  @override
  State<diseaseListScreem> createState() => _diseaseListScreemState();
}

class _diseaseListScreemState extends State<diseaseListScreem> {
DiseaseController diseaseController = Get.put(DiseaseController());
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      diseaseController.getAllDiseaseCall("");
    },);
    // TODO: implement initState
    super.initState();

  }
  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
      child: WillPopScope(
        onWillPop: () async {
          Get.offAll(DashBoardScreen());

          return false;
        },
        child: Scaffold(
          backgroundColor: AppColors.grey1,
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            centerTitle: true,
            iconTheme: IconThemeData(color: Colors.white),
            backgroundColor: AppColors.appColor,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            title: Text(
              "Disease List",
              style: TextStyle(
                  fontFamily: "roboto",
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                  fontSize: Get.width / AppFontsSize.appHeaderTextSize),
            ),
            leading: IconButton(onPressed: () {
              Get.to(DashBoardScreen());
            }, icon: Icon(Icons.arrow_back_ios)),


          ),

          body: Stack(
            children: [
              Column(
                children: [
                   _buildSearchBar(),
                  Expanded(
                    child: Obx(() {
                      if (diseaseController.isLoading6.value) {
                        return displayLoader();
                      } else {
                        if (diseaseController.getAllDiseaseList.isEmpty) {
                          return Center(
                              child: Text(
                                  'No Disease data found ',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontSize: Get.width /
                                        AppFontsSize.appRegularTextSize,
                                    fontFamily: "roboto",
                                  )));
                        } else {
                          return Scrollbar(
                            thickness: 8,
                            thumbVisibility: true,
                            interactive: true,
                            trackVisibility: true,
                            radius: Radius.circular(10),
                            child: ListView.builder(
                              itemCount:
                              diseaseController.getAllDiseaseList.length,
                              padding: EdgeInsets.only(
                                  bottom: MediaQuery.sizeOf(context).width / 5),
                              itemBuilder: (context, index) {
                                final expenseList =
                                diseaseController.getAllDiseaseList[index];

                                return Column(
                                  children:
                                  expenseList.data!.map((disease) {
                                    return Card(
                                      margin: EdgeInsets.symmetric(
                                        horizontal: Get.width * 0.03,
                                        vertical: Get.width * 0.015,
                                      ),
                                      color: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(Get.width * 0.04),
                                      ),
                                      elevation: 3,
                                      child: Padding(
                                        padding: EdgeInsets.all(Get.width * 0.04),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [

                                                  Text(
                                                    "Disease : ${disease.diseaseName ?? ''}",
                                                    style:  TextStyle(
                                                      color: AppColors.black,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 16,
                                                      fontFamily: 'roboto',
                                                    ),
                                                  ),
                                                  Divider(height: Get.width/17),
                                                  Row(
                                                    children: [
                                                      // Icon(
                                                      //   Icons.confirmation_number,
                                                      //   size: 18,
                                                      //   color: AppColors.grey,
                                                      // ),
                                                      // SizedBox(height: Get.width/66),
                                                      Text(
                                                        'Remarks: ${disease.remarks ?? ''}',
                                                        style: TextStyle(
                                                          color: AppColors.black,
                                                          fontWeight: FontWeight.w600,
                                                          fontSize: Get.width * 0.04,
                                                          fontFamily: 'roboto',
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: Get.width/66),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.end,
                                                    children: [
                                                      Tooltip(
                                                        message: 'Edit Disease ',
                                                        child: IconButton(
                                                          onPressed: () {
                                                            // quotationController.getQuotationTermsAndConditionCall("", "");
                                                            // quotationController.getTermsAndConditionsCall(quotation.termsAndCondID ?? '');
                                                            Get.to(() =>addDisease(
                                                              diseaseId: disease.diseaseID.toString(),
                                                              diseaseName: disease.diseaseName.toString(),
                                                              remarks: disease.remarks.toString(),
                                                              from: "Edit",
                                                            ));
                                                          },
                                                          icon: Container(
                                                            padding:  EdgeInsets.all(8),
                                                            decoration: BoxDecoration(
                                                              color: AppColors.appColor,
                                                              borderRadius: BorderRadius.circular(8),
                                                            ),
                                                            child:  Icon(
                                                              Icons.edit_note_outlined,
                                                              color: AppColors.white,
                                                              size: Get.width/18,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(height: Get.width/44),

                                                      Tooltip(
                                                        message: 'Delete Disease ',
                                                        child: IconButton(
                                                          onPressed: () {
                                                            Get.defaultDialog(
                                                              title: 'Delete Disease ',
                                                              titleStyle:  TextStyle(
                                                                fontFamily: 'roboto',
                                                                fontWeight: FontWeight.bold,
                                                                color: AppColors.black,
                                                              ),
                                                              middleText:
                                                              'Are you sure you want to delete Disease  ${disease.diseaseName}?',
                                                              middleTextStyle:  TextStyle(
                                                                fontFamily: 'roboto',
                                                                fontSize: Get.width/22,
                                                              ),
                                                              backgroundColor: Colors.white,
                                                              radius: Get.width*0.1,
                                                              actions: [
                                                                TextButton(
                                                                  onPressed: () {
                                                                    diseaseController.deleteDiseaseCAll(
                                                                        disease.diseaseID.toString());
                                                                    Get.back();
                                                                  },
                                                                  child: Container(
                                                                    padding: EdgeInsets.symmetric(
                                                                      horizontal: Get.width * 0.05,
                                                                      vertical: Get.width * 0.025,
                                                                    ),
                                                                    decoration: BoxDecoration(
                                                                      color: AppColors.appColor,
                                                                      borderRadius: BorderRadius.circular(8),
                                                                    ),
                                                                    child:  Text(
                                                                      'Yes',
                                                                      style: TextStyle(
                                                                        color: AppColors.white,
                                                                        fontFamily: 'roboto',
                                                                        fontSize: Get.width/26,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),

                                                                TextButton(
                                                                  onPressed: () => Get.back(),
                                                                  child: Container(
                                                                    padding: EdgeInsets.symmetric(
                                                                      horizontal: Get.width * 0.05,
                                                                      vertical: Get.width * 0.025,
                                                                    ),
                                                                    decoration: BoxDecoration(
                                                                      color: AppColors.grey,
                                                                      borderRadius: BorderRadius.circular(8),
                                                                    ),
                                                                    child:  Text(
                                                                      'No',
                                                                      style: TextStyle(
                                                                        color: AppColors.white,
                                                                        fontFamily: 'roboto',
                                                                        fontSize: Get.width/26,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            );
                                                          },
                                                          icon: Container(
                                                            padding:  EdgeInsets.all(8),
                                                            decoration: BoxDecoration(
                                                              color: Colors.red ,
                                                              borderRadius: BorderRadius.circular(8),
                                                            ),
                                                            child:  Icon(
                                                              Icons.delete_outline,
                                                              color: AppColors.white,
                                                              size: Get.width/18,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),

                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                );
                              },
                            ),
                          );
                        }
                      }
                    }),
                  )
                ],
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            child: Icon(
              Icons.add,
              color: AppColors.white,
            ),
            backgroundColor: AppColors.appColor,
            onPressed: () {
              Get.to(addDisease(
                from: "Add",
              ));
            },
          ),

        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Get.width * 0.04,
        vertical: Get.height * 0.015,
      ),
      child: AnimatedContainer(
        duration:  Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.grey.withOpacity(0.2),
              blurRadius: 6,
              offset:  Offset(0, 2),
            ),
          ],
        ),
        child: TextField(
          decoration: InputDecoration(
            hintText: "Search...",
            hintStyle: TextStyle(
              fontFamily: "roboto",
              color: AppColors.grey.withOpacity(0.6),
              fontSize: Get.width / 24,
            ),
            prefixIcon: Icon(
              Icons.search,
              color: AppColors.grey.withOpacity(0.6),
              size: Get.width / 18,
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(
              horizontal: Get.width * 0.04,
              vertical: Get.height * 0.015,
            ),
          ),
          style: TextStyle(
            fontFamily: "roboto",
            color: AppColors.black,
            fontSize: Get.width / 24,
          ),
          onChanged: (value) {
          //  _privatePartyController.getPrivateCustomerListCall("1", value);
           diseaseController.getAllDiseaseCall(value);
          },
        ),
      ),
    );
  }
}
