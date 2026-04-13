// class AddExpenseImageModel {
//   String? message;
//   int? status;
//
//   AddExpenseImageModel({this.message, this.status});
//
//   AddExpenseImageModel.fromJson(Map<String, dynamic> json) {
//     message = json['message'] ?? "";
//     status = json['status'] ?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['message'] = this.message;
//     data['status'] = this.status;
//     return data;
//   }
// }
class AddExpenseImageModel {
  AddExpenseImageData? data;
  String? message;
  int? status;

  AddExpenseImageModel({this.data, this.message, this.status});

  AddExpenseImageModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null
        ? AddExpenseImageData.fromJson(json['data'])
        : null;
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    if (data != null) {
      dataMap['data'] = data!.toJson();
    }
    dataMap['message'] = message;
    dataMap['status'] = status;
    return dataMap;
  }
}

class AddExpenseImageData {
  int? expenseEntryID;
  String? image;

  AddExpenseImageData({this.expenseEntryID, this.image});

  AddExpenseImageData.fromJson(Map<String, dynamic> json) {
    expenseEntryID = json['expenseEntryID'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['expenseEntryID'] = expenseEntryID;
    dataMap['image'] = image;
    return dataMap;
  }
}
