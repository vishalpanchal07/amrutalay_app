// class CustomerListModel {
//   List<Data>? data;
//   String? message;
//   int? status;
//
//   CustomerListModel({this.data, this.message, this.status});
//
//   CustomerListModel.fromJson(Map<String, dynamic> json) {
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
//   String? companyName;
//   String? customerID;
//   String? isApproved;
//   String? mobileNo;
//
//   Data({this.companyName, this.customerID, this.isApproved, this.mobileNo});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     companyName = json['CompanyName'] ?? "";
//     customerID = json['CustomerID']?? "";
//     isApproved = json['IsApproved']?? "";
//     mobileNo = json['MobileNo']?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['CompanyName'] = this.companyName;
//     data['CustomerID'] = this.customerID;
//     data['IsApproved'] = this.isApproved;
//     data['MobileNo'] = this.mobileNo;
//     return data;
//   }
// }
class CustomerListModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<CustomerData>? data;

  CustomerListModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  CustomerListModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <CustomerData>[];
      json['data'].forEach((v) {
        data!.add(CustomerData.fromJson(v));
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

class CustomerData {
  int? customerID;
  String? customerName;
  String? whatsAppNo;
  String? lat;
  String? long;
  String? isApproved;

  CustomerData({
    this.customerID,
    this.customerName,
    this.whatsAppNo,
    this.lat,
    this.long,
    this.isApproved,
  });

  CustomerData.fromJson(Map<String, dynamic> json) {
    customerID = json['customerID'];
    customerName = json['customerName'] ?? "";
    whatsAppNo = json['whatsAppNo'] ?? "";
    lat = json['lat'];
    long = json['long'];
    isApproved = json['isApproved'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['customerID'] = customerID;
    data['customerName'] = customerName;
    data['whatsAppNo'] = whatsAppNo;
    data['lat'] = lat;
    data['long'] = long;
    data['isApproved'] = isApproved;
    return data;
  }
}
