class GetTreatmentFollowUpsDataModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<TreatmentData>? data;

  GetTreatmentFollowUpsDataModel({
     this.pageNumber,
     this.pageSize,
     this.succeeded,
     this.message,
     this.status,
    this.errors,
    this.data,
  });

  factory GetTreatmentFollowUpsDataModel.fromJson(Map<String, dynamic> json) {
    return GetTreatmentFollowUpsDataModel(
      pageNumber: json['pageNumber'] ?? 0,
      pageSize: json['pageSize'] ?? 0,
      succeeded: json['succeeded'] ?? false,
      message: json['message'] ?? '',
      status: json['status'] ?? 0,
      errors: json['errors'],
      data: json['data'] != null
          ? List<TreatmentData>.from(
          json['data'].map((x) => TreatmentData.fromJson(x)))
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
      'data': data!.map((x) => x.toJson()).toList(),
    };
  }
}

class TreatmentData {
  int treatmentChildID;
  int treatID;
  String patientName;
  int treatmentID;
  String treatmentName;
  int termsID;
  String termsName;
  String remarks;
  String diseaseName;
  String treatment;
  String terms;
  String followUpDate;

  TreatmentData({
    required this.treatmentChildID,
    required this.treatID,
    required this.patientName,
    required this.treatmentID,
    required this.treatmentName,
    required this.termsID,
    required this.termsName,
    required this.remarks,
    required this.diseaseName,
    required this.treatment,
    required this.terms,
    required this.followUpDate,
  });

  factory TreatmentData.fromJson(Map<String, dynamic> json) {
    return TreatmentData(
      treatmentChildID: json['treatmentChildID'],
      treatID: json['treatID'] ,
      patientName: json['patientName'] ?? '',
      treatmentID: json['treatmentID'] ,
      treatmentName: json['treatmentName'] ?? '',
      termsID: json['termsID'],
      termsName: json['termsName'] ?? '',
      remarks: json['remarks'] ?? '',
      diseaseName: json['diseaseName'] ?? '',
      treatment: json['treatment'] ?? '',
      terms: json['terms'] ?? '',
      followUpDate: json['followUpDate'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'treatmentChildID': treatmentChildID,
      'treatID': treatID,
      'patientName': patientName,
      'treatmentID': treatmentID,
      'treatmentName': treatmentName,
      'termsID': termsID,
      'termsName': termsName,
      'remarks': remarks,
      'diseaseName': diseaseName,
      'treatment': treatment,
      'terms': terms,
      'followUpDate': followUpDate,
    };
  }
}
