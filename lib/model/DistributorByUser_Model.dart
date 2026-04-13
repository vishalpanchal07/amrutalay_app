// class DistributorByUserModel {
//   List<DistributorData>? data;
//   String? message;
//   int? status;
//
//   DistributorByUserModel({this.data, this.message, this.status});
//
//   factory DistributorByUserModel.fromJson(Map<String, dynamic> json) {
//     return DistributorByUserModel(
//       data: json['data'] != null
//           ? List<DistributorData>.from(
//           json['data'].map((x) => DistributorData.fromJson(x)))
//           : null,
//       message: json['message'],
//       status: json['status'],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       "data": data?.map((x) => x.toJson()).toList(),
//       "message": message,
//       "status": status,
//     };
//   }
// }
//
// class DistributorData {
//   String? userID;
//   String? userName;
//   String? userType;
//
//   DistributorData({this.userID, this.userName, this.userType});
//
//   factory DistributorData.fromJson(Map<String, dynamic> json) {
//     return DistributorData(
//       userID: json['UserID'],
//       userName: json['UserName'],
//       userType: json['UserType'],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       "UserID": userID,
//       "UserName": userName,
//       "UserType": userType,
//     };
//   }
// }
class DistributorByUserModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<DistributorUserData>? data;

  DistributorByUserModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  DistributorByUserModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <DistributorUserData>[];
      json['data'].forEach((v) {
        data!.add(DistributorUserData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['pageNumber'] = pageNumber;
    dataMap['pageSize'] = pageSize;
    dataMap['succeeded'] = succeeded;
    dataMap['message'] = message;
    dataMap['status'] = status;
    dataMap['errors'] = errors;
    if (data != null) {
      dataMap['data'] = data!.map((v) => v.toJson()).toList();
    }
    return dataMap;
  }
}

class DistributorUserData {
  int? userID;
  String? userName;
  String? userType;

  DistributorUserData({
    this.userID,
    this.userName,
    this.userType,
  });

  DistributorUserData.fromJson(Map<String, dynamic> json) {
    userID = json['userID'];
    userName = json['userName'];
    userType = json['userType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['userID'] = userID;
    dataMap['userName'] = userName;
    dataMap['userType'] = userType;
    return dataMap;
  }
}
