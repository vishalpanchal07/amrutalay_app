class GetAllTermsModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<TermsData>? data;

  GetAllTermsModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetAllTermsModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <TermsData>[];
      json['data'].forEach((v) {
        data!.add(TermsData.fromJson(v));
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

class TermsData {
  int? termsID;
  String? termsName;
  String? remarks;
  int? isActive;
  String? createdBy;
  String? createdDate;

  TermsData({
    this.termsID,
    this.termsName,
    this.remarks,
    this.isActive,
    this.createdBy,
    this.createdDate,
  });

  TermsData.fromJson(Map<String, dynamic> json) {
    termsID = json['termsID'];
    termsName = json['termsName'];
    remarks = json['remarks'];
    isActive = json['isActive'];
    createdBy = json['createdBy'];
    createdDate = json['createdDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = <String, dynamic>{};
    map['termsID'] = termsID;
    map['termsName'] = termsName;
    map['remarks'] = remarks;
    map['isActive'] = isActive;
    map['createdBy'] = createdBy;
    map['createdDate'] = createdDate;
    return map;
  }
}
