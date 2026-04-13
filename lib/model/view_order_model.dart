// class viewOrderModel {
//   Data? data;
//   String? message;
//   int? status;
//
//   viewOrderModel({this.data, this.message, this.status});
//
//   viewOrderModel.fromJson(Map<String, dynamic> json) {
//     data = json['data'] != null ? new Data.fromJson(json['data']) : null;
//     message = json['message'];
//     status = json['status'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.data != null) {
//       data['data'] = this.data!.toJson();
//     }
//     data['message'] = this.message;
//     data['status'] = this.status;
//     return data;
//   }
// }
//
// class Data {
//   String? amount;
//   String? companyName;
//   String? customerID;
//   String? deliveryDate;
//   String? distributorUserID;
//   String? distibutorName;
//   List<ItemList>? itemList;
//   String? orderDate;
//   String? orderID;
//   String? orderImage;
//   String? orderNo;
//   String? remarks;
//   String? userName;
//
//   Data(
//       {this.amount,
//       this.companyName,
//       this.customerID,
//       this.deliveryDate,
//       this.distributorUserID,
//       this.distibutorName,
//       this.itemList,
//       this.orderDate,
//       this.orderID,
//       this.orderImage,
//       this.orderNo,
//       this.remarks,
//       this.userName});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     amount = json['Amount'] ?? "";
//     companyName = json['CompanyName'] ?? "";
//     customerID = json['CustomerID'] ?? "";
//     distributorUserID = json['DistributorUserID'] ?? "";
//     distibutorName = json['DistibutorName'] ?? "";
//     deliveryDate = json['DeliveryDate'] ?? "";
//     if (json['ItemList'] != null) {
//       itemList = <ItemList>[];
//       json['ItemList'].forEach((v) {
//         itemList!.add(new ItemList.fromJson(v));
//       });
//     }
//     orderDate = json['OrderDate'] ?? "";
//     orderID = json['OrderID'] ?? "";
//     orderImage = json['OrderImage'] ?? "";
//     orderNo = json['OrderNo'] ?? "";
//     remarks = json['Remarks'] ?? "";
//     userName = json['UserName'] ?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['Amount'] = this.amount;
//     data['CompanyName'] = this.companyName;
//     data['CustomerID'] = this.customerID;
//     data['DeliveryDate'] = this.deliveryDate;
//     if (this.itemList != null) {
//       data['ItemList'] = this.itemList!.map((v) => v.toJson()).toList();
//     }
//     data['OrderDate'] = this.orderDate;
//     data['OrderID'] = this.orderID;
//     data['OrderNo'] = this.orderNo;
//     data['Remarks'] = this.remarks;
//     data['UserName'] = this.userName;
//     return data;
//   }
// }
//
// class ItemList {
//   String? amount;
//   String? brandID;
//   String? brandName;
//   String? itemID;
//   String? itemName;
//   String? orderID;
//   String? qty;
//   String? rate;
//   String? srNo;
//
//   ItemList(
//       {this.amount,
//       this.brandID,
//       this.brandName,
//       this.itemID,
//       this.itemName,
//       this.orderID,
//       this.qty,
//       this.rate,
//       this.srNo});
//
//   ItemList.fromJson(Map<String, dynamic> json) {
//     amount = json['Amount'] ?? "";
//     brandID = json['BrandID'] ?? "";
//     brandName = json['BrandName'] ?? "";
//     itemID = json['ItemID'] ?? "";
//     itemName = json['ItemName'] ?? "";
//     orderID = json['OrderID'] ?? "";
//     qty = json['Qty'] ?? "";
//     rate = json['Rate'] ?? "";
//     srNo = json['SrNo'] ?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['Amount'] = this.amount;
//     data['BrandID'] = this.brandID;
//     data['BrandName'] = this.brandName;
//     data['ItemID'] = this.itemID;
//     data['ItemName'] = this.itemName;
//     data['OrderID'] = this.orderID;
//     data['Qty'] = this.qty;
//     data['Rate'] = this.rate;
//     data['SrNo'] = this.srNo;
//     return data;
//   }
// }
class viewOrderModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<OrderData>? data;

  viewOrderModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  viewOrderModel.fromJson(Map<String, dynamic> json) {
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
  String? companyName;
  String? userName;
  int? isCancelled;
  String? remarks;
  int? distributorUserID;
  List<OrderItems>? orderItems;

  OrderData({
    this.orderID,
    this.orderNo,
    this.orderDate,
    this.employeeId,
    this.customerID,
    this.deliveryDate,
    this.amount,
    this.distibutorName,
    this.companyName,
    this.userName,
    this.isCancelled,
    this.remarks,
    this.distributorUserID,
    this.orderItems,
  });

  OrderData.fromJson(Map<String, dynamic> json) {
    orderID = json['orderID'];
    orderNo = json['orderNo'];
    orderDate = json['orderDate'];
    employeeId = json['employeeId'];
    customerID = json['customerID'];
    deliveryDate = json['deliveryDate'];
    amount = (json['amount'] ?? 0).toDouble();
    distibutorName = json['distibutorName'];
    companyName = json['companyName'];
    userName = json['userName'];
    isCancelled = json['isCancelled'];
    remarks = json['remarks'];
    distributorUserID = json['distributorUserID'];
    if (json['orderItems'] != null) {
      orderItems = <OrderItems>[];
      json['orderItems'].forEach((v) {
        orderItems!.add(OrderItems.fromJson(v));
      });
    }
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
    dataMap['companyName'] = companyName;
    dataMap['userName'] = userName;
    dataMap['isCancelled'] = isCancelled;
    dataMap['remarks'] = remarks;
    dataMap['distributorUserID'] = distributorUserID;
    if (orderItems != null) {
      dataMap['orderItems'] = orderItems!.map((v) => v.toJson()).toList();
    }
    return dataMap;
  }
}

class OrderItems {
  int? orderID;
  int? itemID;
  int? brandID;
  int? srNo;
  double? qty;
  double? rate;
  double? amount;
  String? itemName;
  String? brandName;
  String? orderImage;

  OrderItems({
    this.orderID,
    this.itemID,
    this.brandID,
    this.srNo,
    this.qty,
    this.rate,
    this.amount,
    this.itemName,
    this.brandName,
    this.orderImage,
  });

  OrderItems.fromJson(Map<String, dynamic> json) {
    orderID = json['orderID'];
    itemID = json['itemID'];
    brandID = json['brandID'];
    srNo = json['srNo'];
    qty = (json['qty'] ?? 0).toDouble();
    rate = (json['rate'] ?? 0).toDouble();
    amount = (json['amount'] ?? 0).toDouble();
    itemName = json['itemName'];
    brandName = json['brandName'];
    orderImage = json['orderImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['orderID'] = orderID;
    dataMap['itemID'] = itemID;
    dataMap['brandID'] = brandID;
    dataMap['srNo'] = srNo;
    dataMap['qty'] = qty;
    dataMap['rate'] = rate;
    dataMap['amount'] = amount;
    dataMap['itemName'] = itemName;
    dataMap['brandName'] = brandName;
    dataMap['orderImage'] = orderImage;
    return dataMap;
  }
}
