// class BreakInAttendanceModel {
//   Data? data;
//   String? message;
//   int? status;
//
//   BreakInAttendanceModel({this.data, this.message, this.status});
//
//   BreakInAttendanceModel.fromJson(Map<String, dynamic> json) {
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
//   String? breakInTime;
//   String? breakOutTime;
//   String? intime;
//   String? outTime;
//   String? userID;
//
//   Data(
//       {this.breakInTime,
//         this.breakOutTime,
//         this.intime,
//         this.outTime,
//         this.userID});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     breakInTime = json['BreakInTime'];
//     breakOutTime = json['BreakOutTime'];
//     intime = json['Intime'];
//     outTime = json['OutTime'];
//     userID = json['UserID'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['BreakInTime'] = this.breakInTime;
//     data['BreakOutTime'] = this.breakOutTime;
//     data['Intime'] = this.intime;
//     data['OutTime'] = this.outTime;
//     data['UserID'] = this.userID;
//     return data;
//   }
// }
class BreakInAttendanceModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<BreakInAttendanceData>? data;

  BreakInAttendanceModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory BreakInAttendanceModel.fromJson(Map<String, dynamic> json) {
    return BreakInAttendanceModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? (json['data'] as List)
          .map((e) => BreakInAttendanceData.fromJson(e))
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

class BreakInAttendanceData {
  int? employeeId;
  String? intime;
  String? outTime;
  String? breakOutTime;
  String? breakInTime;

  BreakInAttendanceData({
    this.employeeId,
    this.intime,
    this.outTime,
    this.breakOutTime,
    this.breakInTime,
  });

  factory BreakInAttendanceData.fromJson(Map<String, dynamic> json) {
    return BreakInAttendanceData(
      employeeId: json['employeeId'],
      intime: json['intime'] ?? "",
      outTime: json['outTime'] ?? "",
      breakOutTime: json['breakOutTime'] ?? "",
      breakInTime: json['breakInTime'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'employeeId': employeeId,
      'intime': intime,
      'outTime': outTime,
      'breakOutTime': breakOutTime,
      'breakInTime': breakInTime,
    };
  }
}
