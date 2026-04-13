class GetAllLeadModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<LeadData>? data;

  GetAllLeadModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory GetAllLeadModel.fromJson(Map<String, dynamic> json) {
    return GetAllLeadModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] == null
          ? []
          : List<LeadData>.from(
        json['data'].map((x) => LeadData.fromJson(x)),
      ),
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
      "data": data == null
          ? []
          : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
  }
}

class LeadData {
  int? leadID;
  int? leadNo;
  String? leadDate;
  String? patientName;
  String? mobileNo;
  int? cityID;
  String? city;
  int? stateID;
  String? dateofBirth;
  String? centreName;
  int? status;
  String? createdBy;
  String? createdDate;

  LeadData({
    this.leadID,
    this.leadNo,
    this.leadDate,
    this.patientName,
    this.mobileNo,
    this.cityID,
    this.city,
    this.stateID,
    this.dateofBirth,
    this.centreName,
    this.status,
    this.createdBy,
    this.createdDate,
  });

  factory LeadData.fromJson(Map<String, dynamic> json) {
    return LeadData(
      leadID: json["leadID"],
      leadNo: json["leadNo"],
      leadDate: json["leadDate"],
      patientName: json["patientName"] ?? "",
      mobileNo: json["mobileNo"] ?? "",
      cityID: json["cityID"]  ,
      city: json["city"] ?? "",
      stateID: json["stateID"],
      dateofBirth: json["dateofBirth"],
      centreName: json["centreName"] ?? "",
      status: json["status"],
      createdBy: json["createdBy"],
      createdDate: json["createdDate"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "leadID": leadID,
      "leadNo": leadNo,
      "leadDate": leadDate,
      "patientName": patientName,
      "mobileNo": mobileNo,
      "cityID": cityID,
      "city": city,
      "stateID": stateID,
      "dateofBirth": dateofBirth,
      "centreName": centreName,
      "status": status,
      "createdBy": createdBy,
      "createdDate": createdDate,
    };
  }
}
