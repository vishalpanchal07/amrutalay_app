// class AttendanceModel {
//   Data? data;
//   String? message;
//   int? status;
//
//   AttendanceModel({this.data, this.message, this.status});
//
//   AttendanceModel.fromJson(Map<String, dynamic> json) {
//     data = json['data'] != null ? new Data.fromJson(json['data']) : null;
//     message = json['message'];
//     status = json['status'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.data != null) {
//       data['data'] = this.data!.toJson();
//     }
//     data['message'] = this.message;
//     data['status'] = this.status;
//     return data;
//   }
// }
//
// class Data {
//   String? endTime;
//   String? starTime;
//   String? userID;
//
//   Data({this.endTime, this.starTime, this.userID});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     endTime = json['EndTime'] ?? "";
//     starTime = json['StarTime'] ?? "";
//     userID = json['UserID'] ?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['EndTime'] = this.endTime;
//     data['StarTime'] = this.starTime;
//     data['UserID'] = this.userID;
//     return data;
//   }
// }
class AttendanceModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<AttendanceDataNew>? data;

  AttendanceModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    return AttendanceModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? (json['data'] as List)
          .map((e) => AttendanceDataNew.fromJson(e))
          .toList()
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
      'data': data?.map((e) => e.toJson()).toList(),
    };
  }
}

class AttendanceDataNew {
  String? endTime;
  String? starTime; // API uses "starTime" instead of "startTime"
  int? userID;

  AttendanceDataNew({
    this.endTime,
    this.starTime,
    this.userID,
  });

  factory AttendanceDataNew.fromJson(Map<String, dynamic> json) {
    return AttendanceDataNew(
      endTime: json['endTime'] ?? "",
      starTime: json['starTime'] ?? "",
      userID: json['userID'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'endTime': endTime,
      'starTime': starTime,
      'userID': userID,
    };
  }
}

