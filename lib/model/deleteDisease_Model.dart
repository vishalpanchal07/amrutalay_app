class DeleteDiseaseModel {
  String? message;
  int? status;

  DeleteDiseaseModel({this.message, this.status});

  DeleteDiseaseModel.fromJson(Map<String, dynamic> json) {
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
