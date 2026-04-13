class UpdateTreatmentFollowUpsModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<UpdateData>? data;

  UpdateTreatmentFollowUpsModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory UpdateTreatmentFollowUpsModel.fromJson(Map<String, dynamic> json) {
    return UpdateTreatmentFollowUpsModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<UpdateData>.from(
          json['data'].map((x) => UpdateData.fromJson(x)))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "pageNumber": pageNumber,
      "pageSize": pageSize,
      "succeeded": succeeded,
      "message": message,
      "status": status,
      "errors": errors,
      "data": data?.map((e) => e.toJson()).toList(),
    };
  }
}

class UpdateData {
  int? returnValue;
  int? treatmentFollowupID;

  UpdateData({
    this.returnValue,
    this.treatmentFollowupID,
  });

  factory UpdateData.fromJson(Map<String, dynamic> json) {
    return UpdateData(
      returnValue: json['returnValue'],
      treatmentFollowupID: json['treatmentFollowupID'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "returnValue": returnValue,
      "treatmentFollowupID": treatmentFollowupID,
    };
  }
}
