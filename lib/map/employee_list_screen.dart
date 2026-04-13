import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../controller/employee_controller.dart';

import '../model/manager_employee_list_model.dart';
import '../ui/dashboard/dashbaord_screen.dart';
import 'google_map_screen.dart';

class SelectEmployee extends StatefulWidget {
  String? SupoerviserUserID;

  SelectEmployee({super.key, this.SupoerviserUserID});

  @override
  State<SelectEmployee> createState() => _SelectEmployeeState();
}

class _SelectEmployeeState extends State<SelectEmployee> {
  TextEditingController _searchController = TextEditingController();

  bool _isSearching = false;

  EmployeeController _employeeController = Get.put(EmployeeController());

  List<EmployeeListModel> filterEmployeeList(String searchCustomer) {
    String searchLowerCase = searchCustomer.toLowerCase();

    return _employeeController.employeeModel.where((item) {
      return item.data!.any((employeeDetail) {
        return employeeDetail.userName
            .toString()
            .toLowerCase()
            .contains(searchLowerCase);
      });
    }).toList();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _employeeController.getEmployeeListData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
      child: Scaffold(
        backgroundColor: AppColors.grey1,
        appBar: AppBar(
          automaticallyImplyLeading: true,
          backgroundColor: AppColors.grey1,
          leading: IconButton(onPressed: () {
            Get.to(DashBoardScreen());
          }, icon: Icon(CupertinoIcons.back)),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Select Employee',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: "roboto",
                  color: AppColors.appColor,
                  letterSpacing: 1.0,
                  fontSize: Get.width / AppFontsSize.appTitleHeaderTextSize3,
                ),
              ),
            ],
          ),
        ),
        body: Stack(
          children: [
            Column(
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: Get.width / 30,
                    ),
                    Flexible(
                      child: TextFormField(
                        controller: _searchController,
                        autofocus: true,
                        onChanged: (value) {
                          setState(() {
                            _isSearching = value.isNotEmpty;
                          });
                        },
                        decoration: InputDecoration(
                            hintText: 'Search Employee',
                            hintStyle: TextStyle(
                              fontFamily: "roboto",
                              color: Colors.black54,
                              fontWeight: FontWeight.bold,
                              fontSize:
                                  Get.width / AppFontsSize.appHeaderTextSize,
                            ),
                            border: InputBorder.none,
                            suffixIcon: IconButton(
                              icon: Icon(Icons.clear),
                              onPressed: () {
                                setState(() {
                                  _searchController.clear();
                                  _isSearching = false;
                                });
                              },
                            )),
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: Obx(() {
                    if (_employeeController.isLoading.value) {
                      return displayLoader();
                    } else {
                      final filteredCustomer =
                          filterEmployeeList(_searchController.text);
                      _isSearching = _searchController.text.isNotEmpty;

                      if (filteredCustomer.isEmpty) {
                        return Center(
                          child: Text(
                            'No results found',
                            style: TextStyle(
                              fontFamily: "roboto",
                              color: AppColors.appColor,
                              fontWeight: FontWeight.bold,
                              fontSize:
                                  Get.width / AppFontsSize.appHeaderTextSize,
                            ),
                          ),
                        );
                      } else {
                        return ListView.builder(
                          itemCount: _isSearching
                              ? filteredCustomer.length
                              : _employeeController.employeeModel.length,
                          itemBuilder: (context, index) {
                            var item1 = _isSearching
                                ? filteredCustomer[index]
                                : _employeeController.employeeModel[index];
                            Color borderColor = index % 2 == 0
                                ? AppColors.appColor
                                : AppColors.dash_6;

                            return Column(
                              children: item1.data!.map((employeeDetail) {
                                return GestureDetector(
                                  onTap: () {
                                    Get.offAll(RouteMap(

                                      EmployeeID:
                                          employeeDetail.userID.toString(),
                                    ));
                                  },
                                  child: Card(
                                    color: Colors.white,
                                    margin: EdgeInsets.all(Get.width / 45),
                                    elevation: 2,
                                    child: Container(
                                      padding: EdgeInsets.all(Get.width / 20),
                                      decoration: BoxDecoration(
                                        border: Border(
                                          left: BorderSide(
                                            color:
                                                borderColor, // Use the computed color
                                            width: 4.0,
                                          ),
                                        ),
                                        borderRadius: BorderRadius.circular(
                                            Get.width / 32),
                                      ),
                                      child: Column(
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  "${employeeDetail.userName.toString()}",
                                                  style: TextStyle(
                                                    color: AppColors.black,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: Get.width /
                                                        AppFontsSize
                                                            .appSmallTextSize2,
                                                    fontFamily: "roboto",
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            );
                          },
                        );
                      }
                    }
                  }),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
