class GetPatientByIDModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<PatientData>? data;

  GetPatientByIDModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory GetPatientByIDModel.fromJson(Map<String, dynamic> json) =>
      GetPatientByIDModel(
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        succeeded: json["succeeded"],
        message: json["message"],
        status: json["status"],
        errors: json["errors"],
        data: json["data"] == null
            ? []
            : List<PatientData>.from(
            json["data"].map((x) => PatientData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "pageNumber": pageNumber,
    "pageSize": pageSize,
    "succeeded": succeeded,
    "message": message,
    "status": status,
    "errors": errors,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class PatientData {
  int? patientID;
  String? patientName;
  String? mobileNo;
  String? email;
  int? cityID;
  String? cityName;
  int? stateID;
  String? stateName;
  int? gender;
  String? uniquePatientId;
  int? isActive;
  String? createdBy;
  DateTime? createdDate;

  PatientData({
    this.patientID,
    this.patientName,
    this.mobileNo,
    this.email,
    this.cityID,
    this.cityName,
    this.stateID,
    this.stateName,
    this.gender,
    this.uniquePatientId,
    this.isActive,
    this.createdBy,
    this.createdDate,
  });

  factory PatientData.fromJson(Map<String, dynamic> json) => PatientData(
    patientID: json["patientID"],
    patientName: json["patientName"],
    mobileNo: json["mobileNo"],
    email: json["email"],
    cityID: json["cityID"],
    cityName: json["cityName"],
    stateID: json["stateID"],
    stateName: json["stateName"],
    gender: json["gender"],
    uniquePatientId: json["uniquePatientId"],
    isActive: json["isActive"],
    createdBy: json["createdBy"],
    createdDate: json["createdDate"] == null
        ? null
        : DateTime.parse(json["createdDate"]),
  );

  Map<String, dynamic> toJson() => {
    "patientID": patientID,
    "patientName": patientName,
    "mobileNo": mobileNo,
    "email": email,
    "cityID": cityID,
    "cityName": cityName,
    "stateID": stateID,
    "stateName": stateName,
    "gender": gender,
    "uniquePatientId": uniquePatientId,
    "isActive": isActive,
    "createdBy": createdBy,
    "createdDate":
    createdDate == null ? null : createdDate!.toIso8601String(),
  };
}
