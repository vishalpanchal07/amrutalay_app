class GetLeadByIDModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<LeadData>? data;

  GetLeadByIDModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory GetLeadByIDModel.fromJson(Map<String, dynamic> json) {
    return GetLeadByIDModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<LeadData>.from(json['data'].map((x) => LeadData.fromJson(x)))
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    "pageNumber": pageNumber,
    "pageSize": pageSize,
    "succeeded": succeeded,
    "message": message,
    "status": status,
    "errors": errors,
    "data": data != null
        ? List<dynamic>.from(data!.map((x) => x.toJson()))
        : null,
  };
}

// -----------------------------------------------------------
// ✔ LeadData Model
// -----------------------------------------------------------

class LeadData {
  int? leadID;
  int? leadNo;
  String? leadDate;
  String? patientName;
  String? mobileNo;
  String? altMobileNo;
  String? email;
  int? cityID;
  String? cityName;
  int? stateID;
  String? stateName;
  String? refName;
  String? refNo;
  int? status;
  int? financialYear;
  String? createdBy;
  String? createdDate;
  String? city;
  String? dateofBirth;
  String? centreName;
  List<LeadChilds>? leadChilds;

  LeadData({
    this.leadID,
    this.leadNo,
    this.leadDate,
    this.patientName,
    this.mobileNo,
    this.altMobileNo,
    this.email,
    this.cityID,
    this.cityName,
    this.stateID,
    this.stateName,
    this.refName,
    this.refNo,
    this.status,
    this.financialYear,
    this.createdBy,
    this.createdDate,
    this.city,
    this.dateofBirth,
    this.centreName,
    this.leadChilds,
  });

  factory LeadData.fromJson(Map<String, dynamic> json) => LeadData(
    leadID: json["leadID"],
    leadNo: json["leadNo"],
    leadDate: json["leadDate"],
    patientName: json["patientName"] ?? "",
    mobileNo: json["mobileNo"] ?? "",
    altMobileNo: json["altMobileNo"] ?? "",
    email: json["email"] ?? "",
    cityID: json["cityID"],
    cityName: json["cityName"] ?? "",
    stateID: json["stateID"],
    stateName: json["stateName"] ??"",
    refName: json["refName"] ?? "",
    refNo: json["refNo"] ?? "",
    status: json["status"] ?? "",
    financialYear: json["financialYear"],
    createdBy: json["createdBy"],
    createdDate: json["createdDate"],
    city: json["city"] ?? "",
    dateofBirth: json["dateofBirth"] ?? "",
    centreName: json["centreName"] ?? "",
    leadChilds: json["leadChilds"] != null
        ? List<LeadChilds>.from(
        json["leadChilds"].map((x) => LeadChilds.fromJson(x)))
        : null,
  );

  Map<String, dynamic> toJson() => {
    "leadID": leadID,
    "leadNo": leadNo,
    "leadDate": leadDate,
    "patientName": patientName,
    "mobileNo": mobileNo,
    "altMobileNo": altMobileNo,
    "email": email,
    "cityID": cityID,
    "cityName": cityName,
    "stateID": stateID,
    "stateName": stateName,
    "refName": refName,
    "refNo": refNo,
    "status": status,
    "financialYear": financialYear,
    "createdBy": createdBy,
    "createdDate": createdDate,
    "city": city,
    "dateofBirth": dateofBirth,
    "centreName": centreName,
    "leadChilds": leadChilds != null
        ? List<dynamic>.from(leadChilds!.map((x) => x.toJson()))
        : null,
  };
}

// -----------------------------------------------------------
// ✔ LeadChilds Model
// -----------------------------------------------------------

class LeadChilds {
  int? leadID;
  int? leadChildID;
  int? srno;
  int? diseaseID;
  String? leadDiseaseName;
  String? diseaseName;

  LeadChilds({
    this.leadID,
    this.leadChildID,
    this.srno,
    this.diseaseID,
    this.leadDiseaseName,
    this.diseaseName,
  });

  factory LeadChilds.fromJson(Map<String, dynamic> json) => LeadChilds(
    leadID: json["leadID"],
    leadChildID: json["leadChildID"],
    srno: json["srno"],
    diseaseID: json["diseaseID"],
    leadDiseaseName: json["leadDiseaseName"],
    diseaseName: json["diseaseName"],
  );

  Map<String, dynamic> toJson() => {
    "leadID": leadID,
    "leadChildID": leadChildID,
    "srno": srno,
    "diseaseID": diseaseID,
    "leadDiseaseName": leadDiseaseName,
    "diseaseName": diseaseName,
  };
}
