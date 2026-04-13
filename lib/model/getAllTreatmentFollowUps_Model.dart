class GetAllTreatmentFollowUpsModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<TreatmentFollowupData>? data;

  GetAllTreatmentFollowUpsModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory GetAllTreatmentFollowUpsModel.fromJson(Map<String, dynamic> json) {
    return GetAllTreatmentFollowUpsModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? (json['data'] as List)
          .map((e) => TreatmentFollowupData.fromJson(e))
          .toList()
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
      'data': data?.map((e) => e.toJson()).toList(),
    };
  }
}

class TreatmentFollowupData {
  int? treatmentFollowupID;
  int? treatID;
  int? treatmentChildID;
  String? patientName;
  String? personName;
  String? crBy;
  String? crDt;
  int? financialYear;
  String? status;
  int? followUpNo;

  TreatmentFollowupData({
    this.treatmentFollowupID,
    this.treatID,
    this.treatmentChildID,
    this.patientName,
    this.personName,
    this.crBy,
    this.crDt,
    this.financialYear,
    this.status,
    this.followUpNo,
  });

  factory TreatmentFollowupData.fromJson(Map<String, dynamic> json) {
    return TreatmentFollowupData(
      treatmentFollowupID: json['treatmentFollowupID'],
      treatID: json['treatID'],
      treatmentChildID: json['treatmentChildID'],
      patientName: json['patientName'],
      personName: json['personName'],
      crBy: json['crBy'],
      crDt: json['crDt'],
      financialYear: json['financialYear'],
      status: json['status'],
      followUpNo: json['followUpNo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'treatmentFollowupID': treatmentFollowupID,
      'treatID': treatID,
      'treatmentChildID': treatmentChildID,
      'patientName': patientName,
      'personName': personName,
      'crBy': crBy,
      'crDt': crDt,
      'financialYear': financialYear,
      'status': status,
      'followUpNo': followUpNo,
    };
  }
}
