// class AddExpenseModel {
//   String? expenseEntryID;
//   String? message;
//   int? status;
//
//   AddExpenseModel({this.expenseEntryID, this.message, this.status});
//
//   AddExpenseModel.fromJson(Map<String, dynamic> json) {
//     expenseEntryID = json['ExpenseEntryID'] ?? "";
//     message = json['message'] ?? "";
//     status = json['status'] ?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['ExpenseEntryID'] = this.expenseEntryID;
//     data['message'] = this.message;
//     data['status'] = this.status;
//     return data;
//   }
// }
class AddExpenseModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ExpenseData>? data;

  AddExpenseModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  AddExpenseModel.fromJson(Map<String, dynamic> json) {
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

  ExpenseData({this.expenseEntryID});

  ExpenseData.fromJson(Map<String, dynamic> json) {
    expenseEntryID = json['expenseEntryID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['expenseEntryID'] = expenseEntryID;
    return map;
  }
}
