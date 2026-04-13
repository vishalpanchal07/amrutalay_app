// class SearchOrderModel {
//   List<Data>? data;
//   String? message;
//   int? status;
//
//   SearchOrderModel({this.data, this.message, this.status});
//
//   SearchOrderModel.fromJson(Map<String, dynamic> json) {
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(new Data.fromJson(v));
//       });
//     }
//     message = json['message'] ?? "";
//     status = json['status'] ?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     data['message'] = this.message;
//     data['status'] = this.status;
//     return data;
//   }
// }
//
// class Data {
//   String? amount;
//   String? cancelled;
//   String? companyName;
//   String? deliveryDate;
//   String? orderDate;
//   String? orderID;
//   String? orderNo;
//   String? userName;
//
//   Data(
//       {this.amount,
//       this.cancelled,
//       this.companyName,
//       this.deliveryDate,
//       this.orderDate,
//       this.orderID,
//       this.orderNo,
//       this.userName});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     amount = json['Amount'] ?? "";
//     cancelled = json['Cancelled'] ?? " ";
//     companyName = json['CompanyName'] ?? " ";
//     deliveryDate = json['DeliveryDate'] ?? "";
//     orderDate = json['OrderDate'] ?? " ";
//     orderID = json['OrderID'] ?? "";
//     orderNo = json['OrderNo'] ?? "";
//     userName = json['UserName'] ?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['Amount'] = this.amount;
//     data['Cancelled'] = this.cancelled;
//     data['CompanyName'] = this.companyName;
//     data['DeliveryDate'] = this.deliveryDate;
//     data['OrderDate'] = this.orderDate;
//     data['OrderID'] = this.orderID;
//     data['OrderNo'] = this.orderNo;
//     data['UserName'] = this.userName;
//     return data;
//   }
// }
class SearchOrderModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<OrderData>? data;

  SearchOrderModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory SearchOrderModel.fromJson(Map<String, dynamic> json) {
    return SearchOrderModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<OrderData>.from(
          json['data'].map((x) => OrderData.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'succeeded': succeeded,
      'message': message,
      'status': status,
      'errors': errors,
      'data': data != null
          ? List<dynamic>.from(data!.map((x) => x.toJson()))
          : [],
    };
  }
}

class OrderData {
  int? orderID;
  int? orderNo;
  String? orderDate;
  int? employeeId;
  int? comId;
  String? deliveryDate;
  double? totalAmount;
  String? customerName;
  String? personName;
  int? isCancelled;
  String? remarks;

  OrderData({
    this.orderID,
    this.orderNo,
    this.orderDate,
    this.employeeId,
    this.comId,
    this.deliveryDate,
    this.totalAmount,
    this.customerName,
    this.personName,
    this.isCancelled,
    this.remarks,
  });

  factory OrderData.fromJson(Map<String, dynamic> json) {
    return OrderData(
      orderID: json['orderID'],
      orderNo: json['orderNo'],
      orderDate: json['orderDate'],
      employeeId: json['employeeId'],
      comId: json['comId'],
      deliveryDate: json['deliveryDate'],
      totalAmount: (json['totalAmount'] != null)
          ? double.tryParse(json['totalAmount'].toString())
          : null,
      customerName: json['customerName'],
      personName: json['personName'],
      isCancelled: json['isCancelled'],
      remarks: json['remarks'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderID': orderID,
      'orderNo': orderNo,
      'orderDate': orderDate,
      'employeeId': employeeId,
      'comId': comId,
      'deliveryDate': deliveryDate,
      'totalAmount': totalAmount,
      'customerName': customerName,
      'personName': personName,
      'isCancelled': isCancelled,
      'remarks': remarks,
    };
  }
}
