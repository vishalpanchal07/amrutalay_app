// class CustomerDropdownModel {
//   List<CustomerData>? data;
//   String? message;
//   int? status;
//
//   CustomerDropdownModel({this.data, this.message, this.status});
//
//   CustomerDropdownModel.fromJson(Map<String, dynamic> json) {
//     if (json['data'] != null) {
//       data = <CustomerData>[];
//       json['data'].forEach((v) {
//         data!.add(CustomerData.fromJson(v));
//       });
//     }
//     message = json['message'];
//     status = json['status'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> map = {};
//     if (data != null) {
//       map['data'] = data!.map((v) => v.toJson()).toList();
//     }
//     map['message'] = message;
//     map['status'] = status;
//     return map;
//   }
// }
//
// class CustomerData {
//   String? companyName;
//   String? customerID;
//   String? isApproved;
//   String? lat;
//   String? long;
//   String? mobileNo;
//
//   CustomerData(
//       {this.companyName,
//         this.customerID,
//         this.isApproved,
//         this.lat,
//         this.long,
//         this.mobileNo});
//
//   CustomerData.fromJson(Map<String, dynamic> json) {
//     companyName = json['CompanyName'];
//     customerID = json['CustomerID'];
//     isApproved = json['IsApproved'];
//     lat = json['Lat'];
//     long = json['Long'];
//     mobileNo = json['MobileNo'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> map = {};
//     map['CompanyName'] = companyName;
//     map['CustomerID'] = customerID;
//     map['IsApproved'] = isApproved;
//     map['Lat'] = lat;
//     map['Long'] = long;
//     map['MobileNo'] = mobileNo;
//     return map;
//   }
// }
class CustomerDropdownModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<CustomerData>? data;

  CustomerDropdownModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  CustomerDropdownModel.fromJson(Map<String, dynamic> json) {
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
  String? companyName;
  String? isApproved;
  String? whatsAppNo;

  CustomerData({
    this.customerID,
    this.companyName,
    this.isApproved,
    this.whatsAppNo,
  });

  CustomerData.fromJson(Map<String, dynamic> json) {
    customerID = json['customerID'];
    companyName = json['companyName'];
    isApproved = json['isApproved'];
    whatsAppNo = json['whatsAppNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['customerID'] = customerID;
    data['companyName'] = companyName;
    data['isApproved'] = isApproved;
    data['whatsAppNo'] = whatsAppNo;
    return data;
  }
}

