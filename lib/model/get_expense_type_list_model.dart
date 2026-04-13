// class GetExpenseTypeListModel {
//   List<Data>? data;
//   String? message;
//   int? status;
//
//   GetExpenseTypeListModel({this.data, this.message, this.status});
//
//   GetExpenseTypeListModel.fromJson(Map<String, dynamic> json) {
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
//   String? expenseID;
//   String? expenseName;
//
//   Data({this.expenseID, this.expenseName});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     expenseID = json['ExpenseID'] ?? "";
//     expenseName = json['ExpenseName'] ?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['ExpenseID'] = this.expenseID;
//     data['ExpenseName'] = this.expenseName;
//     return data;
//   }
// }
class GetExpenseTypeListModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ExpenseTypeData>? data;

  GetExpenseTypeListModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetExpenseTypeListModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <ExpenseTypeData>[];
      json['data'].forEach((v) {
        data!.add(ExpenseTypeData.fromJson(v));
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

class ExpenseTypeData {
  int? expenseMasterID;
  String? expenseName;

  ExpenseTypeData({this.expenseMasterID, this.expenseName});

  ExpenseTypeData.fromJson(Map<String, dynamic> json) {
    expenseMasterID = json['expenseMasterID'];
    expenseName = json['expenseName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['expenseMasterID'] = expenseMasterID;
    map['expenseName'] = expenseName;
    return map;
  }
}
