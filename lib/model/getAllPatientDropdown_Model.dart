class GetAllPatientDropdownModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<PatientData>? data;

  GetAllPatientDropdownModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory GetAllPatientDropdownModel.fromJson(Map<String, dynamic> json) {
    return GetAllPatientDropdownModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<PatientData>.from(
          json['data'].map((x) => PatientData.fromJson(x)))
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
      'data': data != null
          ? List<dynamic>.from(data!.map((x) => x.toJson()))
          : [],
    };
  }
}

class PatientData {
  String? patientName;

  PatientData({this.patientName});

  factory PatientData.fromJson(Map<String, dynamic> json) {
    return PatientData(
      patientName: json['patientName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'patientName': patientName,
    };
  }
}
