class GetAllTreatmentModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<TreatmentData>? data;

  GetAllTreatmentModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetAllTreatmentModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <TreatmentData>[];
      json['data'].forEach((v) {
        data!.add(TreatmentData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = <String, dynamic>{};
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

class TreatmentData {
  int? treatmentID;
  String? treatmentName;
  String? remarks;
  int? isActive;
  String? createdBy;
  String? createdDate;

  TreatmentData({
    this.treatmentID,
    this.treatmentName,
    this.remarks,
    this.isActive,
    this.createdBy,
    this.createdDate,
  });

  TreatmentData.fromJson(Map<String, dynamic> json) {
    treatmentID = json['treatmentID'];
    treatmentName = json['treatmentName'];
    remarks = json['remarks'];
    isActive = json['isActive'];
    createdBy = json['createdBy'];
    createdDate = json['createdDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = <String, dynamic>{};
    map['treatmentID'] = treatmentID;
    map['treatmentName'] = treatmentName;
    map['remarks'] = remarks;
    map['isActive'] = isActive;
    map['createdBy'] = createdBy;
    map['createdDate'] = createdDate;
    return map;
  }
}
