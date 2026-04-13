class GetAllPatientTreatmentModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<TreatmentData>? data;

  GetAllPatientTreatmentModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetAllPatientTreatmentModel.fromJson(Map<String, dynamic> json) {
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
  int? treatID;
  String? patientName;
  String? email;
  String? mobileNo;
  int? cityID;
  String? cityName;
  int? gender;
  String? age;
  String? visitDate;
  int? financialYear;
  String? createdBy;
  String? createdDate;
  String? city;
  String? dateofBirth;
  String? uniquePatientId;
  int? patientID;

  TreatmentData({
    this.treatID,
    this.patientName,
    this.email,
    this.mobileNo,
    this.cityID,
    this.cityName,
    this.gender,
    this.age,
    this.visitDate,
    this.financialYear,
    this.createdBy,
    this.createdDate,
    this.city,
    this.dateofBirth,
    this.uniquePatientId,
    this.patientID,
  });

  TreatmentData.fromJson(Map<String, dynamic> json) {
    treatID = json['treatID'];
    patientName = json['patientName'];
    email = json['email'];
    mobileNo = json['mobileNo'];
    cityID = json['cityID'];
    cityName = json['cityName'];
    gender = json['gender'];
    age = json['age'];
    visitDate = json['visitDate'];
    financialYear = json['financialYear'];
    createdBy = json['createdBy'];
    createdDate = json['createdDate'];
    city = json['city'];
    dateofBirth = json['dateofBirth'];
    uniquePatientId = json['uniquePatientId'];
    patientID = json['patientID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = <String, dynamic>{};
    map['treatID'] = treatID;
    map['patientName'] = patientName;
    map['email'] = email;
    map['mobileNo'] = mobileNo;
    map['cityID'] = cityID;
    map['cityName'] = cityName;
    map['gender'] = gender;
    map['age'] = age;
    map['visitDate'] = visitDate;
    map['financialYear'] = financialYear;
    map['createdBy'] = createdBy;
    map['createdDate'] = createdDate;
    map['city'] = city;
    map['dateofBirth'] = dateofBirth;
    map['uniquePatientId'] = uniquePatientId;
    map['patientID'] = patientID;
    return map;
  }
}
