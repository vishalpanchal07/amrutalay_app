class GetLeadFollowUpByIdModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<GetLeadFollowUpByIdData>? data;

  GetLeadFollowUpByIdModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetLeadFollowUpByIdModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <GetLeadFollowUpByIdData>[];
      json['data'].forEach((v) {
        data!.add(GetLeadFollowUpByIdData.fromJson(v));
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

class GetLeadFollowUpByIdData {
  int? leadFollowUpID;
  int? leadID;
  String? leadNo;
  String? patientName;
  String? diseaseName;
  String? followupDetails;
  String? personName;
  String? nextFollowupDate;
  String? crBy;
  String? crDt;
  int? financialYear;
  String? status;
  int? followUpNo;
  String? followupDate;

  GetLeadFollowUpByIdData({
    this.leadFollowUpID,
    this.leadID,
    this.leadNo,
    this.patientName,
    this.diseaseName,
    this.followupDetails,
    this.personName,
    this.nextFollowupDate,
    this.crBy,
    this.crDt,
    this.financialYear,
    this.status,
    this.followUpNo,
    this.followupDate,
  });

  GetLeadFollowUpByIdData.fromJson(Map<String, dynamic> json) {
    leadFollowUpID = json['leadFollowUpID'];
    leadID = json['leadID'];
    leadNo = json['leadNo'];
    patientName = json['patientName'];
    diseaseName = json['diseaseName'];
    followupDetails = json['followupDetails'];
    personName = json['personName'];
    nextFollowupDate = json['nextFollowupDate'];
    crBy = json['crBy'];
    crDt = json['crDt'];
    financialYear = json['financialYear'];
    status = json['status'];
    followUpNo = json['followUpNo'];
    followupDate = json['followupDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['leadFollowUpID'] = leadFollowUpID;
    map['leadID'] = leadID;
    map['leadNo'] = leadNo;
    map['patientName'] = patientName;
    map['diseaseName'] = diseaseName;
    map['followupDetails'] = followupDetails;
    map['personName'] = personName;
    map['nextFollowupDate'] = nextFollowupDate;
    map['crBy'] = crBy;
    map['crDt'] = crDt;
    map['financialYear'] = financialYear;
    map['status'] = status;
    map['followUpNo'] = followUpNo;
    map['followupDate'] = followupDate;
    return map;
  }
}
