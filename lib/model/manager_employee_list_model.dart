// class EmployeeListModel {
//   List<Data>? data;
//   String? message;
//   int? status;
//
//   EmployeeListModel({this.data, this.message, this.status});
//
//   EmployeeListModel.fromJson(Map<String, dynamic> json) {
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
//   String? userID;
//   String? userName;
//   String? userType;
//
//   Data({this.userID, this.userName, this.userType});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     userID = json['UserID'] ?? "";
//     userName = json['UserName'] ?? "";
//     userType = json['UserType'] ?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['UserID'] = this.userID;
//     data['UserName'] = this.userName;
//     data['UserType'] = this.userType;
//     return data;
//   }
// }
class EmployeeListModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<EmployeeData>? data;

  EmployeeListModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  EmployeeListModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <EmployeeData>[];
      json['data'].forEach((v) {
        data!.add(EmployeeData.fromJson(v));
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

class EmployeeData {
  int? userID;
  String? userName;
  int? userType;

  EmployeeData({this.userID, this.userName, this.userType});

  EmployeeData.fromJson(Map<String, dynamic> json) {
    userID = json['userID'];
    userName = json['userName'];
    userType = json['userType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['userID'] = userID;
    map['userName'] = userName;
    map['userType'] = userType;
    return map;
  }
}
