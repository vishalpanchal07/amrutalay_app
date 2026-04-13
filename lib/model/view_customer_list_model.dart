// class ViewCustomerListModel {
//   Data? data;
//   String? message;
//   int? status;
//
//   ViewCustomerListModel({this.data, this.message, this.status});
//
//   ViewCustomerListModel.fromJson(Map<String, dynamic> json) {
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
//   String? address;
//   String? cityID;
//   String? cityName;
//   String? companyName;
//   String? creditDays;
//   String? cusotmerID;
//   String? email;
//   String? gSTNo;
//   String? isApproved;
//   String? mobile;
//   String? stateID;
//   String? stateName;
//   String? pinCode;
//   String? bit;
//
//   Data(
//       {this.address,
//         this.cityID,
//         this.cityName,
//         this.companyName,
//         this.creditDays,
//         this.cusotmerID,
//         this.email,
//         this.gSTNo,
//         this.isApproved,
//         this.mobile,
//         this.stateID,
//         this.stateName,
//         this.pinCode,
//         this.bit,
//       });
//
//   Data.fromJson(Map<String, dynamic> json) {
//     address = json['Address'] ?? "";
//     cityID = json['CityID']?? "";
//     cityName = json['CityName']?? "";
//     companyName = json['CompanyName']?? "";
//     creditDays = json['CreditDays']?? "";
//     cusotmerID = json['CusotmerID']?? "";
//     email = json['Email']?? "";
//     gSTNo = json['GSTNo']?? "";
//     isApproved = json['IsApproved']?? "";
//     mobile = json['Mobile']?? "";
//     stateID = json['StateID']?? "";
//     stateName = json['StateName']?? "";
//     pinCode = json['PinCode']?? "";
//     bit = json['Bit']?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['Address'] = this.address;
//     data['CityID'] = this.cityID;
//     data['CityName'] = this.cityName;
//     data['CompanyName'] = this.companyName;
//     data['CreditDays'] = this.creditDays;
//     data['CusotmerID'] = this.cusotmerID;
//     data['Email'] = this.email;
//     data['GSTNo'] = this.gSTNo;
//     data['IsApproved'] = this.isApproved;
//     data['Mobile'] = this.mobile;
//     data['StateID'] = this.stateID;
//     data['StateName'] = this.stateName;
//     data['PinCode'] = this.pinCode;
//     data['Bit'] = this.bit;
//     return data;
//   }
// }
class ViewCustomerListModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<CustomerData>? data;

  ViewCustomerListModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  ViewCustomerListModel.fromJson(Map<String, dynamic> json) {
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
  String? gstNo;
  String? billingAddress;
  int? stateID;
  int? cityID;
  String? whatsAppNo;
  String? emailID;
  String? pinCode;
  String? creditDays;
  String? isApproved;
  String? stateName;
  String? cityName;
  String? bit;

  CustomerData({
    this.customerID,
    this.customerName,
    this.gstNo,
    this.billingAddress,
    this.stateID,
    this.cityID,
    this.whatsAppNo,
    this.emailID,
    this.pinCode,
    this.creditDays,
    this.isApproved,
    this.stateName,
    this.cityName,
    this.bit,
  });

  CustomerData.fromJson(Map<String, dynamic> json) {
    customerID = json['customerID'] ?? "" ;
    customerName = json['customerName'] ?? "";
    gstNo = json['gstNo'] ?? "";
    billingAddress = json['billingAddress'] ?? "";
    stateID = json['stateID'] ?? "";
    cityID = json['cityID'] ?? "";
    whatsAppNo = json['whatsAppNo'] ?? "";
    emailID = json['emailID'] ?? "";
    pinCode = json['pinCode'] ?? "";
    creditDays = json['creditDays'] ?? "";
    isApproved = json['isApproved'] ?? "";
    stateName = json['stateName'] ?? "";
    cityName = json['cityNAme'] ?? ""; // note: backend key has 'A' capitalized
    bit = json['bit'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['customerID'] = customerID;
    data['customerName'] = customerName;
    data['gstNo'] = gstNo;
    data['billingAddress'] = billingAddress;
    data['stateID'] = stateID;
    data['cityID'] = cityID;
    data['whatsAppNo'] = whatsAppNo;
    data['emailID'] = emailID;
    data['pinCode'] = pinCode;
    data['creditDays'] = creditDays;
    data['isApproved'] = isApproved;
    data['stateName'] = stateName;
    data['cityNAme'] = cityName; // keep same key as API
    data['bit'] = bit;
    return data;
  }
}
