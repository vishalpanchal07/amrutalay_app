// class CancelOrderModel {
//   String? message;
//   int? status;
//
//   CancelOrderModel({this.message, this.status});
//
//   CancelOrderModel.fromJson(Map<String, dynamic> json) {
//     message = json['message'];
//     status = json['status'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['message'] = this.message;
//     data['status'] = this.status;
//     return data;
//   }
// }
class CancelOrderModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<CancelOrderData>? data;

  CancelOrderModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  CancelOrderModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <CancelOrderData>[];
      json['data'].forEach((v) {
        data!.add(CancelOrderData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['pageNumber'] = pageNumber;
    data['pageSize'] = pageSize;
    data['succeeded'] = succeeded;
    data['message'] = message;
    data['status'] = status;
    data['errors'] = errors;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CancelOrderData {
  int? orderID;
  int? orderNo;
  String? orderDate;
  String? deliveryDate;
  double? amount;
  String? companyName;
  String? userName;
  int? cancelled;

  CancelOrderData({
    this.orderID,
    this.orderNo,
    this.orderDate,
    this.deliveryDate,
    this.amount,
    this.companyName,
    this.userName,
    this.cancelled,
  });

  CancelOrderData.fromJson(Map<String, dynamic> json) {
    orderID = json['orderID'];
    orderNo = json['orderNo'];
    orderDate = json['orderDate'];
    deliveryDate = json['deliveryDate'];
    amount = (json['amount'] as num?)?.toDouble();
    companyName = json['companyName'];
    userName = json['userName'];
    cancelled = json['cancelled'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['orderID'] = orderID;
    data['orderNo'] = orderNo;
    data['orderDate'] = orderDate;
    data['deliveryDate'] = deliveryDate;
    data['amount'] = amount;
    data['companyName'] = companyName;
    data['userName'] = userName;
    data['cancelled'] = cancelled;
    return data;
  }
}
