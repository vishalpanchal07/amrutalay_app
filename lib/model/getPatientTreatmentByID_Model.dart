class GetPatientTreatmentByIDModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<PatientTreatmentData>? data;

  GetPatientTreatmentByIDModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetPatientTreatmentByIDModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <PatientTreatmentData>[];
      json['data'].forEach((v) {
        data!.add(PatientTreatmentData.fromJson(v));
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

class PatientTreatmentData {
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
  List<TreatmentChilds>? treatmentChilds;

  PatientTreatmentData({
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
    this.treatmentChilds,
  });

  PatientTreatmentData.fromJson(Map<String, dynamic> json) {
    treatID = json['treatID'];
    patientName = json['patientName'] ?? "";
    email = json['email'] ?? "";
    mobileNo = json['mobileNo'] ?? "";
    cityID = json['cityID'];
    cityName = json['cityName'] ?? "";
    gender = json['gender'] ?? "";
    age = json['age'] ?? "";
    visitDate = json['visitDate'] ?? "";
    financialYear = json['financialYear'] ;
    createdBy = json['createdBy'];
    createdDate = json['createdDate'];
    city = json['city'] ?? "";
    dateofBirth = json['dateofBirth'] ?? "";
    uniquePatientId = json['uniquePatientId'];
    patientID = json['patientID'];

    if (json['treatmentChilds'] != null) {
      treatmentChilds = <TreatmentChilds>[];
      json['treatmentChilds'].forEach((v) {
        treatmentChilds!.add(TreatmentChilds.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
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

    if (treatmentChilds != null) {
      map['treatmentChilds'] =
          treatmentChilds!.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class TreatmentChilds {
  int? treatmentChildID;
  int? treatID;
  int? srNo;
  int? treatmentID;
  String? treatmentName;
  int? termsID;
  String? termsName;
  String? remarks;
  String? diseaseName;
  String? duration;
  String? reminderDate;
  String? fileUpload;
  String? treatment;
  String? terms;

  TreatmentChilds({
    this.treatmentChildID,
    this.treatID,
    this.srNo,
    this.treatmentID,
    this.treatmentName,
    this.termsID,
    this.termsName,
    this.remarks,
    this.diseaseName,
    this.duration,
    this.reminderDate,
    this.fileUpload,
    this.treatment,
    this.terms,
  });

  TreatmentChilds.fromJson(Map<String, dynamic> json) {
    treatmentChildID = json['treatmentChildID'];
    treatID = json['treatID'];
    srNo = json['srNo'];
    treatmentID = json['treatmentID'];
    treatmentName = json['treatmentName'];
    termsID = json['termsID'];
    termsName = json['termsName'];
    remarks = json['remarks'];
    diseaseName = json['diseaseName'];
    duration = json['duration'];
    reminderDate = json['reminderDate'];
    fileUpload = json['fileUpload'];
    treatment = json['treatment'];
    terms = json['terms'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['treatmentChildID'] = treatmentChildID;
    map['treatID'] = treatID;
    map['srNo'] = srNo;
    map['treatmentID'] = treatmentID;
    map['treatmentName'] = treatmentName;
    map['termsID'] = termsID;
    map['termsName'] = termsName;
    map['remarks'] = remarks;
    map['diseaseName'] = diseaseName;
    map['duration'] = duration;
    map['reminderDate'] = reminderDate;
    map['fileUpload'] = fileUpload;
    map['treatment'] = treatment;
    map['terms'] = terms;
    return map;
  }
}
