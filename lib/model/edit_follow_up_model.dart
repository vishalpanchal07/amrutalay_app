// class EditVisitFollowUpListModel {
//   String? message;
//   int? status;
//
//   EditVisitFollowUpListModel({this.message, this.status});
//
//   EditVisitFollowUpListModel.fromJson(Map<String, dynamic> json) {
//     message = json['message'];
//     status = json['status'];
//   }
// }
class EditVisitFollowUpListModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<EditVisitFollowUpData>? data;

  EditVisitFollowUpListModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory EditVisitFollowUpListModel.fromJson(Map<String, dynamic> json) {
    return EditVisitFollowUpListModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<EditVisitFollowUpData>.from(
          json['data'].map((x) => EditVisitFollowUpData.fromJson(x)))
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

class EditVisitFollowUpData {
  int? visitEntryID;
  int? visitFollowupID;

  EditVisitFollowUpData({
    this.visitEntryID,
    this.visitFollowupID,
  });

  factory EditVisitFollowUpData.fromJson(Map<String, dynamic> json) {
    return EditVisitFollowUpData(
      visitEntryID: json['visitEntryID'],
      visitFollowupID: json['visitFollowupID'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'visitEntryID': visitEntryID,
      'visitFollowupID': visitFollowupID,
    };
  }
}
