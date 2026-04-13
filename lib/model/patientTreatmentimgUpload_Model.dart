class PatientTreatmentImgUploadModel {
  Data? data;
  String? message;
  int? status;

  PatientTreatmentImgUploadModel({
    this.data,
    this.message,
    this.status,
  });

  PatientTreatmentImgUploadModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = message;
    data['status'] = status;
    return data;
  }
}

class Data {
  int? treatmentChildID;
  String? fileUpload;

  Data({
    this.treatmentChildID,
    this.fileUpload,
  });

  Data.fromJson(Map<String, dynamic> json) {
    treatmentChildID = json['treatmentChildID'];
    fileUpload = json['fileUpload'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['treatmentChildID'] = treatmentChildID;
    data['fileUpload'] = fileUpload;
    return data;
  }
}
