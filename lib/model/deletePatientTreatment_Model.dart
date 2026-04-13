class DeletePatientTreatmentModel {
  String? message;
  int? status;

  DeletePatientTreatmentModel({
    this.message,
    this.status,
  });

  DeletePatientTreatmentModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['message'] = message;
    map['status'] = status;
    return map;
  }
}
