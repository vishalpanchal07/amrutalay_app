// class GetExpenseListModel {
//   List<Data>? data;
//   String? message;
//   int? status;
//
//   GetExpenseListModel({this.data, this.message, this.status});
//
//   GetExpenseListModel.fromJson(Map<String, dynamic> json) {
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
//   String? companyName;
//   String? customerID;
//   String? expenseDate;
//   String? expenseDetails;
//   String? expenseID;
//   String? expenseName;
//   String? expenseTypeID;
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
//         this.expenseName,
//         this.expenseTypeID,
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
//     expenseName = json['ExpenseName'] ?? "";
//     expenseTypeID = json['ExpenseTypeID'] ?? "";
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
//     data['ExpenseName'] = this.expenseName;
//     data['ExpenseTypeID'] = this.expenseTypeID;
//     data['Image'] = this.image;
//     data['Status'] = this.status;
//     data['UserName'] = this.userName;
//     return data;
//   }
// }
class GetExpenseListModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ExpenseData>? data;

  GetExpenseListModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetExpenseListModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <ExpenseData>[];
      json['data'].forEach((v) {
        data!.add(ExpenseData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['pageNumber'] = pageNumber;
    map['pageSize'] = pageSize;
    map['succeeded'] = succeeded;
    map['message'] = message;
    map['status'] = status;
    map['errors'] = errors;
    if (data != null) {
      map['data'] = data!.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class ExpenseData {
  int? expenseEntryID;
  String? expenseDate;
  int? userID;
  int? customerID;
  double? amount;
  String? customerName;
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

  ExpenseData.fromJson(Map<String, dynamic> json) {
    expenseEntryID = json['expenseEntryID'];
    expenseDate = json['expenseDate'];
    userID = json['userID'];
    customerID = json['customerID'];
    amount = (json['amount'] as num?)?.toDouble();
    customerName = json['customerName'];
    personName = json['personName'];
    status = json['status'];
    image = json['image'];
    expenseDetails = json['expenseDetails'];
    expenseTypeID = json['expenseTypeID'];
    expenseName = json['expenseName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['expenseEntryID'] = expenseEntryID;
    map['expenseDate'] = expenseDate;
    map['userID'] = userID;
    map['customerID'] = customerID;
    map['amount'] = amount;
    map['customerName'] = customerName;
    map['personName'] = personName;
    map['status'] = status;
    map['image'] = image;
    map['expenseDetails'] = expenseDetails;
    map['expenseTypeID'] = expenseTypeID;
    map['expenseName'] = expenseName;
    return map;
  }
}
