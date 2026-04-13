// class DistributorListModel {
//   List<Data>? data;
//   String? message;
//   int? status;
//
//   DistributorListModel({this.data, this.message, this.status});
//
//   DistributorListModel.fromJson(Map<String, dynamic> json) {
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
class DistributorListModel {
  List<Data>? data;
  String? message;
  int? status;

  DistributorListModel({this.data, this.message, this.status});

  DistributorListModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    if (data != null) {
      dataMap['data'] = data!.map((v) => v.toJson()).toList();
    }
    dataMap['message'] = message;
    dataMap['status'] = status;
    return dataMap;
  }
}

class Data {
  String? userID;
  String? userName;
  String? userType;

  Data({this.userID, this.userName, this.userType});

  Data.fromJson(Map<String, dynamic> json) {
    userID = json['userID']?.toString() ?? "";
    userName = json['userName'] ?? "";
    userType = json['userType'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['userID'] = userID;
    dataMap['userName'] = userName;
    dataMap['userType'] = userType;
    return dataMap;
  }
}
