// class OrderbyDistributorModel {
//   List<OrderData>? data;
//   String? message;
//   int? status;
//
//   OrderbyDistributorModel({this.data, this.message, this.status});
//
//   factory OrderbyDistributorModel.fromJson(Map<String, dynamic> json) {
//     return OrderbyDistributorModel(
//       data: json['data'] != null
//           ? List<OrderData>.from(json['data'].map((x) => OrderData.fromJson(x)))
//           : null,
//       message: json['message'],
//       status: json['status'],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       "data": data?.map((x) => x.toJson()).toList(),
//       "message": message,
//       "status": status,
//     };
//   }
// }
//
// class OrderData {
//   String? amount;
//   String? companyName;
//   String? customerID;
//   String? deliveryDate;
//   String? distibutorName;
//   String? distributorUserID;
//   String? orderDate;
//   String? orderID;
//   String? orderNo;
//   String? remarks;
//   String? userName;
//
//   OrderData({
//     this.amount,
//     this.companyName,
//     this.customerID,
//     this.deliveryDate,
//     this.distibutorName,
//     this.distributorUserID,
//     this.orderDate,
//     this.orderID,
//     this.orderNo,
//     this.remarks,
//     this.userName,
//   });
//
//   factory OrderData.fromJson(Map<String, dynamic> json) {
//     return OrderData(
//       amount: json['Amount'],
//       companyName: json['CompanyName'],
//       customerID: json['CustomerID'],
//       deliveryDate: json['DeliveryDate'],
//       distibutorName: json['DistibutorName'],
//       distributorUserID: json['DistributorUserID'],
//       orderDate: json['OrderDate'],
//       orderID: json['OrderID'],
//       orderNo: json['OrderNo'],
//       remarks: json['Remarks'],
//       userName: json['UserName'],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       "Amount": amount,
//       "CompanyName": companyName,
//       "CustomerID": customerID,
//       "DeliveryDate": deliveryDate,
//       "DistibutorName": distibutorName,
//       "DistributorUserID": distributorUserID,
//       "OrderDate": orderDate,
//       "OrderID": orderID,
//       "OrderNo": orderNo,
//       "Remarks": remarks,
//       "UserName": userName,
//     };
//   }
// }
class OrderbyDistributorModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<OrderData>? data;

  OrderbyDistributorModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  OrderbyDistributorModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <OrderData>[];
      json['data'].forEach((v) {
        data!.add(OrderData.fromJson(v));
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

class OrderData {
  int? orderID;
  int? orderNo;
  String? orderDate;
  int? employeeId;
  int? customerID;
  String? deliveryDate;
  double? amount;
  String? distibutorName;
  String? customerName;
  String? personName;
  int? isCancelled;
  String? remarks;
  int? distributorUserID;

  OrderData({
    this.orderID,
    this.orderNo,
    this.orderDate,
    this.employeeId,
    this.customerID,
    this.deliveryDate,
    this.amount,
    this.distibutorName,
    this.customerName,
    this.personName,
    this.isCancelled,
    this.remarks,
    this.distributorUserID,
  });

  OrderData.fromJson(Map<String, dynamic> json) {
    orderID = json['orderID'];
    orderNo = json['orderNo'];
    orderDate = json['orderDate'];
    employeeId = json['employeeId'];
    customerID = json['customerID'];
    deliveryDate = json['deliveryDate'];
    amount = (json['amount'] != null)
        ? double.tryParse(json['amount'].toString())
        : null;
    distibutorName = json['distibutorName'];
    customerName = json['customerName'];
    personName = json['personName'];
    isCancelled = json['isCancelled'];
    remarks = json['remarks'];
    distributorUserID = json['distributorUserID'];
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
    dataMap['distibutorName'] = distibutorName;
    dataMap['customerName'] = customerName;
    dataMap['personName'] = personName;
    dataMap['isCancelled'] = isCancelled;
    dataMap['remarks'] = remarks;
    dataMap['distributorUserID'] = distributorUserID;
    return dataMap;
  }
}
