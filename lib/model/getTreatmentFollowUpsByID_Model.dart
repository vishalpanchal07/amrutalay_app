class GetTreatmentFollowUpsByIDModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<TreatmentFollowupData>? data;

  GetTreatmentFollowUpsByIDModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory GetTreatmentFollowUpsByIDModel.fromJson(Map<String, dynamic> json) {
    return GetTreatmentFollowUpsByIDModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<TreatmentFollowupData>.from(
          json['data'].map((x) => TreatmentFollowupData.fromJson(x)))
          : null,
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
      'data': data?.map((x) => x.toJson()).toList(),
    };
  }
}

class TreatmentFollowupData {
  int? treatmentFollowupID;
  int? treatID;
  int? treatmentChildID;
  String? patientName;
  String? personName;
  String? crBy;
  String? crDt;
  int? financialYear;
  String? status;
  int? followUpNo;
  List<TreatmentFollowUpsChilds>? treatmentFollowUpsChilds;

  TreatmentFollowupData({
    this.treatmentFollowupID,
    this.treatID,
    this.treatmentChildID,
    this.patientName,
    this.personName,
    this.crBy,
    this.crDt,
    this.financialYear,
    this.status,
    this.followUpNo,
    this.treatmentFollowUpsChilds,
  });

  factory TreatmentFollowupData.fromJson(Map<String, dynamic> json) {
    return TreatmentFollowupData(
      treatmentFollowupID: json['treatmentFollowupID'],
      treatID: json['treatID'],
      treatmentChildID: json['treatmentChildID'],
      patientName: json['patientName'],
      personName: json['personName'],
      crBy: json['crBy'],
      crDt: json['crDt'],
      financialYear: json['financialYear'],
      status: json['status'],
      followUpNo: json['followUpNo'],
      treatmentFollowUpsChilds: json['treatmentFollowUpsChilds'] != null
          ? List<TreatmentFollowUpsChilds>.from(
          json['treatmentFollowUpsChilds']
              .map((x) => TreatmentFollowUpsChilds.fromJson(x)))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'treatmentFollowupID': treatmentFollowupID,
      'treatID': treatID,
      'treatmentChildID': treatmentChildID,
      'patientName': patientName,
      'personName': personName,
      'crBy': crBy,
      'crDt': crDt,
      'financialYear': financialYear,
      'status': status,
      'followUpNo': followUpNo,
      'treatmentFollowUpsChilds':
      treatmentFollowUpsChilds?.map((x) => x.toJson()).toList(),
    };
  }
}

class TreatmentFollowUpsChilds {
  int? treatmentFollowupID;
  int? srNo;
  String? diseaseName;
  String? treatmentType;
  String? termsName;
  String? medicineDetails;
  String? followupDetails;
  String? followupDate;
  String? nextFollowupVisitDate;

  TreatmentFollowUpsChilds({
    this.treatmentFollowupID,
    this.srNo,
    this.diseaseName,
    this.treatmentType,
    this.termsName,
    this.medicineDetails,
    this.followupDetails,
    this.followupDate,
    this.nextFollowupVisitDate,
  });

  factory TreatmentFollowUpsChilds.fromJson(Map<String, dynamic> json) {
    return TreatmentFollowUpsChilds(
      treatmentFollowupID: json['treatmentFollowupID'],
      srNo: json['srNo'],
      diseaseName: json['diseaseName'],
      treatmentType: json['treatmentType'],
      termsName: json['termsName'],
      medicineDetails: json['medicineDetails'],
      followupDetails: json['followupDetails'],
      followupDate: json['followupDate'],
      nextFollowupVisitDate: json['nextFollowupVisitDate'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'treatmentFollowupID': treatmentFollowupID,
      'srNo': srNo,
      'diseaseName': diseaseName,
      'treatmentType': treatmentType,
      'termsName': termsName,
      'medicineDetails': medicineDetails,
      'followupDetails': followupDetails,
      'followupDate': followupDate,
      'nextFollowupVisitDate': nextFollowupVisitDate,
    };
  }
}
