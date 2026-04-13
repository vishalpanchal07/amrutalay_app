import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../controller/customer_controller.dart';
import '../dashboard/dashbaord_screen.dart';
import 'add_customer_screen.dart';
import 'map_Customer.dart';

class CustomerListScreen extends StatefulWidget {
  const CustomerListScreen({Key? key}) : super(key: key);

  @override
  State<CustomerListScreen> createState() => _CustomerListScreenState();
}

class _CustomerListScreenState extends State<CustomerListScreen> {
  CustomerController _customerController = Get.put(CustomerController());
  TextEditingController _searchController = TextEditingController();
  DateTime? _selected;

  bool _isSearching = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _selected = DateTime.now();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _customerController.getCustomerListData("");
    });
  }

  void _makePhoneCall(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri, mode: LaunchMode.externalApplication);
    } else {
      print("Could not launch dialer");
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentMonthYear =
        DateFormat.MMM().format(_selected ?? DateTime.now()) +
            '/' +
            DateFormat('yyyy').format(_selected ?? DateTime.now());

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        Get.offAll(DashBoardScreen());
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.appColor,
          centerTitle: true,
          automaticallyImplyLeading: false,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(30),
            ),
          ),
          title: Text(
            "Party List",
            style: TextStyle(

                fontWeight: FontWeight.bold,
                color: AppColors.white,
                fontSize: Get.width / AppFontsSize.appHeaderTextSize

            ),
          ),
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios),
            onPressed: () {
              Get.offAll(DashBoardScreen());
            },
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        body: Stack(
          children: [
            Column(
              children: [
                Row(children: [
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.only(top: Get.width / 20),
                      padding: EdgeInsets.symmetric(horizontal: Get.width / 28),
                      child: TextField(
                        controller: _searchController,
                        autofocus: false,
                        onChanged: (value) {
                          setState(() {
                            _customerController.getCustomerListData(
                                _searchController.text.toString());
                            _isSearching = value.isNotEmpty;

                            if (_searchController.text.isEmpty) {
                              _customerController.getCustomerListData("");
                            }
                          });
                        },
                        decoration: InputDecoration(
                          hintText: 'Search Party',
                          labelStyle: TextStyle(
                            fontFamily: "Sans",
                            color: AppColors.grey,
                            fontSize:
                                Get.width / AppFontsSize.appRegularTextSize,
                          ),
                          border: OutlineInputBorder(
                              borderSide: BorderSide(color: AppColors.border),
                              borderRadius:
                                  BorderRadius.circular(Get.width / 28)),
                          suffixIcon: _isSearching
                              ? IconButton(
                                  icon: Icon(Icons.clear),
                                  onPressed: () {
                                    setState(() {
                                      _searchController.clear();
                                      _customerController
                                          .getCustomerListData("");

                                      _isSearching = false;
                                    });
                                  },
                                )
                              : Padding(
                                  padding: EdgeInsets.only(
                                      left: Get.width / 14,
                                      right: Get.width / 25),
                                  child: SizedBox(
                                      height: Get.width / 20,
                                      width: Get.width / 20,
                                      child: Icon(Icons.search)),
                                ),
                        ),
                      ),
                    ),
                  ),
                ]),
                SizedBox(height: Get.width / 20),
                Expanded(
                  child: Obx(() {
                    if (_customerController.isLoading.value) {
                      return displayLoader();
                    } else {
                      if (!_customerController.hasData.value) {
                        return Center(
                            child: Text('No Party data found',
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontSize: Get.width /
                                      AppFontsSize.appRegularTextSize,
                                  fontFamily: "roboto",
                                )));
                      } else {
                        return Scrollbar(
                          thickness: 6,
                          thumbVisibility: true,
                          interactive: true,
                          trackVisibility: true,
                          radius: Radius.circular(10),
                          child: ListView.builder(
                            padding: EdgeInsets.only(
                                bottom: MediaQuery.sizeOf(context).width / 5),
                            itemCount:
                                _customerController.customerListModel.length,
                            itemBuilder: (context, index) {
                              final expenseList =
                                  _customerController.customerListModel[index];

                              return Column(
                                children: expenseList.data!.map((customerList) {
                                  return Container(
                                    margin: EdgeInsets.only(
                                      top:
                                          MediaQuery.sizeOf(context).width / 30,
                                      left:
                                          MediaQuery.sizeOf(context).width / 30,
                                      right:
                                          MediaQuery.sizeOf(context).width / 30,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.white,
                                      border: Border.all(
                                        width: 0.4,
                                        color: AppColors.border,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                          MediaQuery.sizeOf(context).width /
                                              20),
                                    ),
                                    child: Column(
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            color: AppColors.shad_container,
                                            borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(20),
                                                topRight: Radius.circular(20)),
                                          ),
                                          padding: EdgeInsets.only(
                                            top: Get.width / 35,
                                            left: Get.width / 25,
                                            right: Get.width / 25,
                                            bottom: Get.width / 35,
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                child: Text(
                                                  "Company Name :",
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                      letterSpacing: 1.0,
                                                      fontSize: MediaQuery
                                                                  .sizeOf(
                                                                      context)
                                                              .width /
                                                          AppFontsSize
                                                              .appRegularTextSize,
                                                      fontFamily: "Plus",
                                                      color: AppColors.black,
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width /
                                                        2.3,
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width /
                                                          2.3,
                                                  child: Text(
                                                    "${customerList.customerName.toString()}",
                                                    maxLines: 5,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                        fontSize: MediaQuery
                                                                    .sizeOf(
                                                                        context)
                                                                .width /
                                                            AppFontsSize
                                                                .appRegularTextSize,
                                                        fontFamily: "Plus",
                                                        letterSpacing: 1.0,
                                                        color: AppColors.black,
                                                        fontWeight:
                                                            FontWeight.normal),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          padding: EdgeInsets.only(
                                            top: Get.width / 35,
                                            left: Get.width / 25,
                                            right: Get.width / 25,
                                            bottom: Get.width / 35,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.white,
                                          ),
                                          child: Row(
                                            children: [
                                              GestureDetector(
                                                child: Container(
                                                  child: Text(
                                                    "Mobile No:",
                                                    maxLines: 5,
                                                    overflow: TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                      fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize,
                                                      fontFamily: "Plus",
                                                      letterSpacing: 1.0,
                                                      color: AppColors.black,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                  width: MediaQuery.sizeOf(context).width / 2.3,
                                                ),
                                              ),
                                              Flexible(
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        "${customerList.whatsAppNo.toString()}",
                                                        maxLines: 5,
                                                        overflow: TextOverflow.ellipsis,
                                                        style: TextStyle(
                                                          fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize,
                                                          fontFamily: "Plus",
                                                          letterSpacing: 1.0,
                                                          color: AppColors.black,
                                                          fontWeight: FontWeight.normal,
                                                        ),
                                                      ),
                                                    ),
                                                    IconButton(
                                                      icon: Icon(Icons.call, color: Colors.green),
                                                      onPressed: () => _makePhoneCall(customerList.whatsAppNo.toString()),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          padding: EdgeInsets.only(

                                              bottom: Get.width / 35),
                                          child: Row(
                                            children: [
                                              GestureDetector(
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: AppColors.appColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width /
                                                                40),
                                                  ),
                                                  child: Icon(
                                                    Icons.edit_note,
                                                    color: AppColors.white,
                                                    size: MediaQuery.sizeOf(
                                                                context)
                                                            .width /
                                                        AppFontsSize
                                                            .appTitleHeaderTextSize4,
                                                  ),
                                                  padding: EdgeInsets.all(
                                                      Get.width / 55),
                                                ),
                                                onTap: () {
                                                  Get.to(AddCustomer(
                                                    from: "Edit",
                                                    id: customerList.customerID
                                                        .toString(),
                                                  ));
                                                },
                                              ),
                                              SizedBox(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width /
                                                          10),

                                              GestureDetector(
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: AppColors.orange,
                                                    borderRadius:
                                                    BorderRadius.circular(
                                                        MediaQuery.sizeOf(
                                                            context)
                                                            .width /
                                                            40),
                                                  ),
                                                  child: Icon(
                                                    Icons.location_on_outlined,
                                                    color: AppColors.white,
                                                    size: MediaQuery.sizeOf(
                                                        context)
                                                        .width /
                                                        AppFontsSize
                                                            .appTitleHeaderTextSize4,
                                                  ),
                                                  padding: EdgeInsets.all(
                                                      Get.width / 55),
                                                ),
                                                onTap: () {
                                                  Get.to(CustomerMap(

                                                    UserID: customerList.customerID
                                                        .toString(),
                                                  )
                                                  );
                                                },
                                              ),
                                              SizedBox(
                                                  width:
                                                  MediaQuery.sizeOf(context)
                                                      .width /
                                                      24),
                                            ],
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                          ),
                                        ),
                                      ],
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
                ),
              ],
            )
          ],
        ),
        floatingActionButton: FloatingActionButton(
          child: Icon(
            Icons.add,
            color: AppColors.white,
          ),
          backgroundColor: AppColors.appColor,
          onPressed: () {
            Get.to(AddCustomer(
              from: "Add",
            ));
          },
        ),
      ),
    );
  }
}
