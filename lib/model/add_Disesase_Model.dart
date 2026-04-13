class AddDiseaseModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<DiseaseData>? data;

  AddDiseaseModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  AddDiseaseModel.fromJson(Map<String, dynamic> json) {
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
  int? returnValue;

  DiseaseData({this.diseaseID, this.returnValue});

  DiseaseData.fromJson(Map<String, dynamic> json) {
    diseaseID = json['diseaseID'];
    returnValue = json['returnValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['diseaseID'] = diseaseID;
    map['returnValue'] = returnValue;
    return map;
  }
}
