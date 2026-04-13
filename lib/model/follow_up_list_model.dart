// class FollowUpListModel {
//   List<Data>? data;
//   String? message;
//   int? status;
//
//   FollowUpListModel({this.data, this.message, this.status});
//
//   FollowUpListModel.fromJson(dynamic json) {
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(new Data.fromJson(v));
//       });
//     }
//     message = json['message'];
//     status = json['status'];
//   }
// }
//
// class Data {
//   String? department;
//   String? followupDetails;
//   String? nextFollowupVisitDate;
//   String? personName;
//   String? employeeName;
//   String? status;
//   String? userID;
//   String? VisitFollowupID;
//   String? VisitEntryID;
//
//   Data(
//       {this.department,
//         this.followupDetails,
//         this.nextFollowupVisitDate,
//         this.personName,
//         this.employeeName,
//         this.status,
//         this.userID,
//         this.VisitFollowupID,
//         this.VisitEntryID
//
//       });
//
//   Data.fromJson(dynamic json) {
//     department = json['Department'] ?? "";
//     followupDetails = json['FollowupDetails'] ?? "";
//     nextFollowupVisitDate = json['NextFollowupVisitDate'] ?? "";
//     personName = json['PersonName'] ?? "";
//     employeeName = json['EmployeeName'] ?? "";
//     status = json['Status'] ?? "";
//     userID = json['UserID'] ?? "";
//     VisitFollowupID = json['VisitFollowupID'] ?? "";
//     VisitEntryID = json['VisitEntryID'] ?? "";
//   }
// }
class FollowUpListModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<FollowUpData>? data;

  FollowUpListModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory FollowUpListModel.fromJson(Map<String, dynamic> json) {
    return FollowUpListModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<FollowUpData>.from(
          json['data'].map((x) => FollowUpData.fromJson(x)))
          : null,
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
      'data': data != null
          ? List<dynamic>.from(data!.map((x) => x.toJson()))
          : null,
    };
  }
}

class FollowUpData {
  String? department;
  String? personName;
  String? followupDetails;
  String? nextFollowupVisitDate;
  String? status;
  int? visitFollowupID;
  int? userID;
  String? employeeName;
  int? visitEntryID;

  FollowUpData({
    this.department,
    this.personName,
    this.followupDetails,
    this.nextFollowupVisitDate,
    this.status,
    this.visitFollowupID,
    this.userID,
    this.employeeName,
    this.visitEntryID,
  });

  factory FollowUpData.fromJson(Map<String, dynamic> json) {
    return FollowUpData(
      department: json['department'],
      personName: json['personName'],
      followupDetails: json['followupDetails'],
      nextFollowupVisitDate: json['nextFollowupVisitDate'],
      status: json['status'],
      visitFollowupID: json['visitFollowupID'],
      userID: json['userID'],
      employeeName: json['employeeName'],
      visitEntryID: json['visitEntryID'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'department': department,
      'personName': personName,
      'followupDetails': followupDetails,
      'nextFollowupVisitDate': nextFollowupVisitDate,
      'status': status,
      'visitFollowupID': visitFollowupID,
      'userID': userID,
      'employeeName': employeeName,
      'visitEntryID': visitEntryID,
    };
  }
}
