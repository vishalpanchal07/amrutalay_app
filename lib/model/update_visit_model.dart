// class UpdateVisitModel {
//   String? message;
//   int? status;
//
//   UpdateVisitModel({this.message, this.status});
//
//   UpdateVisitModel.fromJson(Map<String, dynamic> json) {
//     message = json['message'];
//     status = json['status'];
//   }
// }
class UpdateVisitModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<VisitData>? data;

  UpdateVisitModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory UpdateVisitModel.fromJson(Map<String, dynamic> json) {
    return UpdateVisitModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<VisitData>.from(
          json['data'].map((x) => VisitData.fromJson(x)))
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
      'data': data?.map((x) => x.toJson()).toList(),
    };
  }
}

class VisitData {
  int? visitEntryID;

  VisitData({this.visitEntryID});

  factory VisitData.fromJson(Map<String, dynamic> json) {
    return VisitData(
      visitEntryID: json['visitEntryID'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'visitEntryID': visitEntryID,
    };
  }
}
