class AddPatientModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<PatientAddData>? data;

  AddPatientModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  AddPatientModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <PatientAddData>[];
      json['data'].forEach((v) {
        data!.add(PatientAddData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['pageNumber'] = pageNumber;
    map['pageSize'] = pageSize;
    map['succeeded'] = succeeded;
    map['message'] = message;
    map['status'] = status;
    map['errors'] = errors;

    if (data != null) {
      map['data'] = data!.map((v) => v.toJson()).toList();
    }

    return map;
  }
}
class PatientAddData {
  String? patientID;
  int? returnValue;

  PatientAddData({this.patientID, this.returnValue});

  PatientAddData.fromJson(Map<String, dynamic> json) {
    patientID = json['patientID']?.toString(); // Safe null to string
    returnValue = json['returnValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['patientID'] = patientID;
    map['returnValue'] = returnValue;
    return map;
  }
}
