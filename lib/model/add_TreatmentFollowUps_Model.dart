class AddTreatmentFollowUpsModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<AddTreatmentFollowUpsData>? data;

  AddTreatmentFollowUpsModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  AddTreatmentFollowUpsModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <AddTreatmentFollowUpsData>[];
      json['data'].forEach((v) {
        data!.add(AddTreatmentFollowUpsData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['pageNumber'] = pageNumber;
    data['pageSize'] = pageSize;
    data['succeeded'] = succeeded;
    data['message'] = message;
    data['status'] = status;
    data['errors'] = errors;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

/// DATA CLASS
class AddTreatmentFollowUpsData {
  int? returnValue;
  int? treatmentFollowupID;
  int? treatID;

  AddTreatmentFollowUpsData({
    this.returnValue,
    this.treatmentFollowupID,
    this.treatID,
  });

  AddTreatmentFollowUpsData.fromJson(Map<String, dynamic> json) {
    returnValue = json['returnValue'];
    treatmentFollowupID = json['treatmentFollowupID'];
    treatID = json['treatID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['returnValue'] = returnValue;
    data['treatmentFollowupID'] = treatmentFollowupID;
    data['treatID'] = treatID;
    return data;
  }
}
