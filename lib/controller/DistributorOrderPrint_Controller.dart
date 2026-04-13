
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../model/DistributorByUser_Model.dart';
import '../model/OrderbyDistributor_Model.dart';

class DistributorOrderPrintController extends GetxController {
  RxList<DistributorByUserModel> distributorByUserModel = <DistributorByUserModel>[].obs;
  RxList<OrderbyDistributorModel> orderByDistributorModel = <OrderbyDistributorModel>[].obs;
  TextEditingController dateController = TextEditingController();
  var selectedDistributor = Rx<DistributorByUserModel?>(null);
  var isLoading6 = false.obs;
  var isLoading7 = false.obs;
  var allPdfPaths = <String>[].obs;
  DateTime? selected = DateTime.now();
  @override
  void onInit() {
    super.onInit();
    getDistributorByUserListData;
  }

  void getDistributorByUserListData(String employeeId) async {
    isLoading6(true);
    distributorByUserModel.clear();
    var distributorByUserObs = APICall().getDistributorByUserResponse(employeeId);
    distributorByUserObs.then((value) {
      GetStorage().write("Employeeeee", value.data![0].userID.toString());
      if (value.data != null) {
        distributorByUserModel
            .addAll(value.data!.map((data) => DistributorByUserModel(data: [data])));
      }
      isLoading6(false);
      update();
    });
  }

  // void orderDistributorListDataCall(String DistributorUserID,String FromDate,String ToDate) {
  //   isLoading7(true);
  //   orderByDistributorModel.clear();
  //   var orderByDistributorObs = APICall().getOrderByDistributorList(DistributorUserID, FromDate, ToDate);
  //   orderByDistributorObs.then((value) {
  //     orderByDistributorModel.clear();
  //     orderByDistributorModel.add(value);
  //
  //     if (value.status.toString() == "200") {
  //       GetStorage().write('CustomerID', value.data![0].customerID.toString());
  //       GetStorage().write('DistributorUserID', value.data![0].distributorUserID.toString());
  //       fetchAllPdfs(value.data!);
  //       isLoading7(false);
  //       update();
  //     } else if (value.status.toString() == "201") {
  //       Get.snackbar('Alert', value.message.toString(),
  //           colorText: AppColors.white, backgroundColor: Colors.red);
  //     }
  //   });
  // }
  void orderDistributorListDataCall(String distributorUserID, String fromDate, String toDate) {
    if (distributorUserID == 'null' || distributorUserID.isEmpty) {
      isLoading7(false);
      Get.snackbar('Error', 'Distributor ID is invalid',
          colorText: AppColors.white, backgroundColor: Colors.red);
      return;
    }

    isLoading7(true);
    orderByDistributorModel.clear();
    var orderByDistributorObs = APICall().getOrderByDistributorList(distributorUserID, fromDate, toDate);
    orderByDistributorObs.then((value) {
      orderByDistributorModel.clear();
      orderByDistributorModel.add(value);

      if (value.status == 200 && value.data != null && value.data!.isNotEmpty) {
        GetStorage().write('CustomerID', value.data![0].customerID.toString());
        GetStorage().write('DistributorUserID', value.data![0].distributorUserID.toString());
        fetchAllPdfs(value.data!);
      } else {
        // Handle empty data or status 201
        Get.snackbar(
          'Info',
          'No data found for the selected Date',
          colorText: AppColors.white,
          backgroundColor: Colors.red,
        );
      }
      isLoading7(false); // Ensure loading is stopped
      update(); // Refresh UI
    }).catchError((e) {
      isLoading7(false); // Stop loading on error
      Get.snackbar('Error', 'Failed to fetch orders: $e',
          colorText: AppColors.white, backgroundColor: Colors.red);
      update();
    });

    // Log the request for debugging
    print('orderDistributorListDataCall: DistributorUserID=$distributorUserID, FromDate=$fromDate, ToDate=$toDate');
  }

  Future<void> fetchAllPdfs(List<OrderData> orders) async {
    allPdfPaths.clear();
    final directory = await _getSaveDirectory();
    if (directory == null) {
      Get.snackbar('Error', 'Failed to access storage directory',
          colorText: AppColors.white, backgroundColor: Colors.red);
      return;
    }

    for (var order in orders) {
      try {
        final fileName = 'order_${order.orderID}.pdf';
        final filePath = '${directory.path}/$fileName';
        final file = File(filePath);

        if (!await file.exists()) {
          final pdfBytes = await APICall().oderDistributorPrintResponse(order.orderID.toString(),dateController.text);
          await file.writeAsBytes(pdfBytes);
        }
        allPdfPaths.add(filePath);
      } catch (e) {
        print('Error processing PDF for order ${order.orderID}: $e');
        // Get.snackbar('Error', 'Failed to process PDF for order ${order.orderID}',
        //     colorText: AppColors.white, backgroundColor: Colors.red);
      }
    }
  }

  Future<Uint8List> generateCombinedPdf(List<OrderData> orders) async {
    final pdf = pw.Document();
    bool hasValidPdf = false;

    for (var order in orders) {
      try {
        final pdfBytes = await APICall().oderDistributorPrintResponse(order.distributorUserID.toString(),dateController.text);
        final pages = await Printing.raster(pdfBytes, dpi: 72).toList();

        for (final page in pages) {
          final image = pw.MemoryImage(await page.toPng());
          pdf.addPage(
            pw.Page(
              pageFormat: PdfPageFormat.a4,
              build: (context) => pw.Center(child: pw.Image(image)),
            ),
          );
        }
        hasValidPdf = true;
      } catch (e) {
        print('Error adding PDF for order ${order.orderID}: $e');
        Get.snackbar('Warning', 'Failed to include PDF for order ${order.orderID}',
            colorText: AppColors.white, backgroundColor: Colors.orange);
      }
    }

    if (!hasValidPdf) {
      throw Exception('No valid PDFs were generated');
    }

    return pdf.save();
  }

  Future<String> saveCombinedPdf(Uint8List pdfBytes) async {
    if (await _checkStoragePermission()) {
      final directory = await _getSaveDirectory();
      if (directory != null) {
        final filePath = '${directory.path}/combined_orders_${DateTime.now().millisecondsSinceEpoch}.pdf';
        final file = File(filePath);
        await file.writeAsBytes(pdfBytes);
        return filePath;
      } else {
        throw Exception('Failed to get save directory');
      }
    } else {
      throw Exception('Storage permission denied');
    }
  }

  Future<bool> _checkStoragePermission() async {
    var androidVersion = Platform.isAndroid ? await _getAndroidSDKVersion() : 0;
    if (androidVersion >= 30) {
      return await Permission.manageExternalStorage.request().isGranted;
    } else {
      return await Permission.storage.request().isGranted;
    }
  }

  Future<int> _getAndroidSDKVersion() async {
    var plugin = DeviceInfoPlugin();
    var androidInfo = await plugin.androidInfo;
    return androidInfo.version.sdkInt ?? 0;
  }

  Future<Directory?> _getSaveDirectory() async {
    try {
      Directory? directory;
      if (Platform.isAndroid) {
        directory = await getExternalStorageDirectory();
        if (directory != null) {
          directory = Directory('${directory.path}/BS_Sales_order_pdf');
        }
      } else {
        directory = await getApplicationDocumentsDirectory();
      }

      if (directory != null && !await directory.exists()) {
        await directory.create(recursive: true);
      }
      return directory;
    } catch (e) {
      print('Error creating directory: $e');
      return null;
    }
  }
  Future<void> downloadSinglePdf(OrderData order) async {
    try {
      if (await _checkStoragePermission()) {
        final directory = await _getSaveDirectory();
        if (directory == null) {
          Get.snackbar('Error', 'Failed to access storage directory',
              colorText: AppColors.white, backgroundColor: Colors.red);
          return;
        }

        final fileName = 'order_${order.orderID}.pdf';
        final filePath = '${directory.path}/$fileName';
        final file = File(filePath);

        if (!await file.exists()) {
          final pdfBytes = await APICall().oderDistributorPrintResponse(order.orderID.toString(),dateController.text);
          await file.writeAsBytes(pdfBytes);
        }

        // Add to allPdfPaths if not already present
        if (!allPdfPaths.contains(filePath)) {
          allPdfPaths.add(filePath);
        }

        Get.snackbar('Success', 'PDF saved at: $filePath',
            colorText: AppColors.white, backgroundColor: Colors.green);
      } else {
        Get.snackbar('Error', 'Storage permission denied',
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    } catch (e) {
      print('Error downloading PDF for order ${order.orderID}: $e');
      Get.snackbar('Error', 'Failed to download PDF for order ${order.orderID}: $e',
          colorText: AppColors.white, backgroundColor: Colors.red);
    }
  }

}