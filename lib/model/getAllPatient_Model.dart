class GetAllPatientModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<PatientData>? data;

  GetAllPatientModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetAllPatientModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <PatientData>[];
      json['data'].forEach((v) {
        data!.add(PatientData.fromJson(v));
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

class PatientData {
  int? patientID;
  String? patientName;
  String? mobileNo;
  String? email;
  int? cityID;
  int? stateID;
  int? gender;
  String? uniquePatientId;
  int? isActive;
  String? createdBy;
  String? createdDate;

  PatientData({
    this.patientID,
    this.patientName,
    this.mobileNo,
    this.email,
    this.cityID,
    this.stateID,
    this.gender,
    this.uniquePatientId,
    this.isActive,
    this.createdBy,
    this.createdDate,
  });

  PatientData.fromJson(Map<String, dynamic> json) {
    patientID = json['patientID'];
    patientName = json['patientName'];
    mobileNo = json['mobileNo'] ?? "";
    email = json['email'] ?? "";
    cityID = json['cityID'];
    stateID = json['stateID'];
    gender = json['gender'];
    uniquePatientId = json['uniquePatientId'];
    isActive = json['isActive'];
    createdBy = json['createdBy'];
    createdDate = json['createdDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['patientID'] = patientID;
    data['patientName'] = patientName;
    data['mobileNo'] = mobileNo;
    data['email'] = email;
    data['cityID'] = cityID;
    data['stateID'] = stateID;
    data['gender'] = gender;
    data['uniquePatientId'] = uniquePatientId;
    data['isActive'] = isActive;
    data['createdBy'] = createdBy;
    data['createdDate'] = createdDate;
    return data;
  }
}
