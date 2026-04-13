// class ChangePasswordModel {
//   String? message;
//   int? status;
//
//   ChangePasswordModel({this.message, this.status});
//
//   ChangePasswordModel.fromJson( dynamic json) {
//     message = json['message'];
//     status = json['status'];
//   }
// }
class ChangePasswordModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<dynamic>? data;

  ChangePasswordModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  ChangePasswordModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    data = json['data'] != null ? List<dynamic>.from(json['data']) : [];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['pageNumber'] = pageNumber;
    data['pageSize'] = pageSize;
    data['succeeded'] = succeeded;
    data['message'] = message;
    data['status'] = status;
    data['errors'] = errors;
    data['data'] = this.data;
    return data;
  }
}
