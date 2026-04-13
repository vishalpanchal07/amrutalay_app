class LeadFollowUpModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<LeadFollowUpData>? data;

  LeadFollowUpModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  LeadFollowUpModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <LeadFollowUpData>[];
      json['data'].forEach((v) {
        data!.add(LeadFollowUpData.fromJson(v));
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

class LeadFollowUpData {
  int? leadFollowupID;
  int? followupNo;
  String? leadNo;
  String? patientName;
  String? diseaseName;
  String? followupDate;
  String? personName;
  String? followupDetails;
  String? nextFollowupDate;
  String? status;
  String? crBy;
  String? crDt;

  LeadFollowUpData({
    this.leadFollowupID,
    this.followupNo,
    this.leadNo,
    this.patientName,
    this.diseaseName,
    this.followupDate,
    this.personName,
    this.followupDetails,
    this.nextFollowupDate,
    this.status,
    this.crBy,
    this.crDt,
  });

  LeadFollowUpData.fromJson(Map<String, dynamic> json) {
    leadFollowupID = json['leadFollowupID'];
    followupNo = json['followupNo'];
    leadNo = json['leadNo'];
    patientName = json['patientName'];
    diseaseName = json['diseaseName'];
    followupDate = json['followupDate'];
    personName = json['personName'];
    followupDetails = json['followupDetails'];
    nextFollowupDate = json['nextFollowupDate'];
    status = json['status'];
    crBy = json['crBy'];
    crDt = json['crDt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['leadFollowupID'] = leadFollowupID;
    map['followupNo'] = followupNo;
    map['leadNo'] = leadNo;
    map['patientName'] = patientName;
    map['diseaseName'] = diseaseName;
    map['followupDate'] = followupDate;
    map['personName'] = personName;
    map['followupDetails'] = followupDetails;
    map['nextFollowupDate'] = nextFollowupDate;
    map['status'] = status;
    map['crBy'] = crBy;
    map['crDt'] = crDt;
    return map;
  }
}
