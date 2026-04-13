// class GetOrderListModel {
//   List<Data>? data;
//   String? message;
//   int? status;
//
//   GetOrderListModel({this.data, this.message, this.status});
//
//   GetOrderListModel.fromJson(Map<String, dynamic> json) {
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(new Data.fromJson(v));
//       });
//     }
//     message = json['message'];
//     status = json['status'];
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
//         this.cancelled,
//         this.companyName,
//         this.deliveryDate,
//         this.orderDate,
//         this.orderID,
//         this.orderNo,
//         this.userName});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     amount = json['Amount'] ?? "";
//     cancelled = json['Cancelled'] ?? "";
//     companyName = json['CompanyName'] ?? "";
//     deliveryDate = json['DeliveryDate'] ?? "";
//     orderDate = json['OrderDate'] ?? "";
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
class GetOrderListModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<OrderListData>? data;

  GetOrderListModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetOrderListModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <OrderListData>[];
      json['data'].forEach((v) {
        data!.add(OrderListData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['pageNumber'] = pageNumber;
    dataMap['pageSize'] = pageSize;
    dataMap['succeeded'] = succeeded;
    dataMap['message'] = message;
    dataMap['status'] = status;
    dataMap['errors'] = errors;
    if (data != null) {
      dataMap['data'] = data!.map((v) => v.toJson()).toList();
    }
    return dataMap;
  }
}

class OrderListData {
  int? orderID;
  int? orderNo;
  String? orderDate;
  int? employeeId;
  int? customerID;
  String? deliveryDate;
  double? amount;
  String? customerName;
  String? userName;
  int? isCancelled;
  String? remarks;

  OrderListData({
    this.orderID,
    this.orderNo,
    this.orderDate,
    this.employeeId,
    this.customerID,
    this.deliveryDate,
    this.amount,
    this.customerName,
    this.userName,
    this.isCancelled,
    this.remarks,
  });

  OrderListData.fromJson(Map<String, dynamic> json) {
    orderID = json['orderID'];
    orderNo = json['orderNo'];
    orderDate = json['orderDate'];
    employeeId = json['employeeId'];
    customerID = json['customerID'];
    deliveryDate = json['deliveryDate'];
    amount = (json['amount'] ?? 0).toDouble();
    customerName = json['customerName'];
    userName = json['userName'];
    isCancelled = json['isCancelled'];
    remarks = json['remarks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['orderID'] = orderID;
    dataMap['orderNo'] = orderNo;
    dataMap['orderDate'] = orderDate;
    dataMap['employeeId'] = employeeId;
    dataMap['customerID'] = customerID;
    dataMap['deliveryDate'] = deliveryDate;
    dataMap['amount'] = amount;
    dataMap['customerName'] = customerName;
    dataMap['userName'] = userName;
    dataMap['isCancelled'] = isCancelled;
    dataMap['remarks'] = remarks;
    return dataMap;
  }
}
