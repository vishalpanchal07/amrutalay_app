class GetDiseaseByIDModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<DiseaseData>? data;

  GetDiseaseByIDModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetDiseaseByIDModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <DiseaseData>[];
      json['data'].forEach((v) {
        data!.add(DiseaseData.fromJson(v));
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
class DiseaseData {
  int? diseaseID;
  String? diseaseName;
  String? remarks;
  int? isActive;
  String? createdBy;
  String? createdDate;

  DiseaseData({
    this.diseaseID,
    this.diseaseName,
    this.remarks,
    this.isActive,
    this.createdBy,
    this.createdDate,
  });

  DiseaseData.fromJson(Map<String, dynamic> json) {
    diseaseID = json['diseaseID'];
    diseaseName = json['diseaseName'] ?? "";
    remarks = json['remarks'] ?? "";
    isActive = json['isActive'];
    createdBy = json['createdBy'];
    createdDate = json['createdDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['diseaseID'] = diseaseID;
    map['diseaseName'] = diseaseName;
    map['remarks'] = remarks;
    map['isActive'] = isActive;
    map['createdBy'] = createdBy;
    map['createdDate'] = createdDate;
    return map;
  }
}
