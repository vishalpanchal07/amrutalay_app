class GetLeadDataModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<LeadData>? data;

  GetLeadDataModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory GetLeadDataModel.fromJson(Map<String, dynamic> json) {
    return GetLeadDataModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<LeadData>.from(
          json['data'].map((x) => LeadData.fromJson(x)))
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

class LeadData {
  String? patientName;
  String? mobileNo;
  int? cityID;
  String? city;
  String? email;
  String? dateofBirth;

  LeadData({
    this.patientName,
    this.mobileNo,
    this.cityID,
    this.city,
    this.email,
    this.dateofBirth,
  });

  factory LeadData.fromJson(Map<String, dynamic> json) {
    return LeadData(
      patientName: json['patientName'],
      mobileNo: json['mobileNo'],
      cityID: json['cityID'],
      city: json['city'],
      email: json['email'],
      dateofBirth: json['dateofBirth'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'patientName': patientName,
      'mobileNo': mobileNo,
      'cityID': cityID,
      'city': city,
      'email': email,
      'dateofBirth': dateofBirth,
    };
  }
}
