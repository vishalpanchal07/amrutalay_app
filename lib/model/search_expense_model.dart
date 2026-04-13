// class SearchExpenseModel {
//   List<Data>? data;
//   String? message;
//   int? status;
//
//   SearchExpenseModel({this.data, this.message, this.status});
//
//   SearchExpenseModel.fromJson(Map<String, dynamic> json) {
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
//   String? companyName;
//   String? customerID;
//   String? expenseDate;
//   String? expenseDetails;
//   String? expenseID;
//   String? expenseTypeID;
//   String? expenseName;
//   String? image;
//   String? status;
//   String? userName;
//
//   Data(
//       {this.amount,
//         this.companyName,
//         this.customerID,
//         this.expenseDate,
//         this.expenseDetails,
//         this.expenseID,
//         this.expenseTypeID,
//         this.expenseName,
//         this.image,
//         this.status,
//         this.userName});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     amount = json['Amount'] ?? "";
//     companyName = json['CompanyName'] ?? "";
//     customerID = json['CustomerID'] ?? "";
//     expenseDate = json['ExpenseDate'] ?? "";
//     expenseDetails = json['ExpenseDetails'] ?? "";
//     expenseID = json['ExpenseID'] ?? "";
//     expenseTypeID = json['ExpenseTypeID'] ?? "";
//     expenseName = json['ExpenseName'] ?? "";
//     image = json['Image'] ?? "";
//     status = json['Status'] ?? "";
//     userName = json['UserName'] ?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['Amount'] = this.amount;
//     data['CompanyName'] = this.companyName;
//     data['CustomerID'] = this.customerID;
//     data['ExpenseDate'] = this.expenseDate;
//     data['ExpenseDetails'] = this.expenseDetails;
//     data['ExpenseID'] = this.expenseID;
//     data['ExpenseTypeID'] = this.expenseTypeID;
//     data['ExpenseName'] = this.expenseName;
//     data['Image'] = this.image;
//     data['Status'] = this.status;
//     data['UserName'] = this.userName;
//     return data;
//   }
// }
class SearchExpenseModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ExpenseData>? data;

  SearchExpenseModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory SearchExpenseModel.fromJson(Map<String, dynamic> json) {
    return SearchExpenseModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<ExpenseData>.from(
          json['data'].map((x) => ExpenseData.fromJson(x)))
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

class ExpenseData {
  int? expenseEntryID;
  String? expenseDate;
  int? userID;
  dynamic customerID;
  double? amount;
  dynamic customerName;
  String? personName;
  String? status;
  String? image;
  String? expenseDetails;
  int? expenseTypeID;
  String? expenseName;

  ExpenseData({
    this.expenseEntryID,
    this.expenseDate,
    this.userID,
    this.customerID,
    this.amount,
    this.customerName,
    this.personName,
    this.status,
    this.image,
    this.expenseDetails,
    this.expenseTypeID,
    this.expenseName,
  });

  factory ExpenseData.fromJson(Map<String, dynamic> json) {
    return ExpenseData(
      expenseEntryID: json['expenseEntryID'],
      expenseDate: json['expenseDate'],
      userID: json['userID'],
      customerID: json['customerID'],
      amount: (json['amount'] != null)
          ? double.tryParse(json['amount'].toString())
          : null,
      customerName: json['customerName'],
      personName: json['personName'],
      status: json['status'],
      image: json['image'],
      expenseDetails: json['expenseDetails'],
      expenseTypeID: json['expenseTypeID'],
      expenseName: json['expenseName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'expenseEntryID': expenseEntryID,
      'expenseDate': expenseDate,
      'userID': userID,
      'customerID': customerID,
      'amount': amount,
      'customerName': customerName,
      'personName': personName,
      'status': status,
      'image': image,
      'expenseDetails': expenseDetails,
      'expenseTypeID': expenseTypeID,
      'expenseName': expenseName,
    };
  }
}
