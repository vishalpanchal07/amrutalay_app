// class DeleteExpenseModel {
//   String? message;
//   int? status;
//
//   DeleteExpenseModel({this.message, this.status});
//
//   DeleteExpenseModel.fromJson(Map<String, dynamic> json) {
//     message = json['message'];
//     status = json['status'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['message'] = this.message;
//     data['status'] = this.status;
//     return data;
//   }
// }
class DeleteExpenseModel {
  dynamic data;
  String? message;
  int? status;

  DeleteExpenseModel({this.data, this.message, this.status});

  DeleteExpenseModel.fromJson(Map<String, dynamic> json) {
    data = json['data'];
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['data'] = data;
    map['message'] = message;
    map['status'] = status;
    return map;
  }
}
