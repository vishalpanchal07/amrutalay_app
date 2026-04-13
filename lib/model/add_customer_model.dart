// class AddCustomerModel {
//   String? customerID;
//   String? message;
//   int? status;
//
//   AddCustomerModel({this.customerID, this.message, this.status});
//
//   AddCustomerModel.fromJson(Map<String, dynamic> json) {
//     customerID = json['CustomerID'] ?? "";
//     message = json['message'] ?? "";
//     status = json['status'] ?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['CustomerID'] = this.customerID;
//     data['message'] = this.message;
//     data['status'] = this.status;
//     return data;
//   }
// }
class AddCustomerModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<CustomerData>? data;

  AddCustomerModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  AddCustomerModel.fromJson(Map<String, dynamic> json) {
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

  CustomerData({this.customerID});

  CustomerData.fromJson(Map<String, dynamic> json) {
    customerID = json['customerID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['customerID'] = customerID;
    return data;
  }
}
