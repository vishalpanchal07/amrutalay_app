class DeletePatientModel {
  String? message;
  int? status;

  DeletePatientModel({
    this.message,
    this.status,
  });

  factory DeletePatientModel.fromJson(Map<String, dynamic> json) {
    return DeletePatientModel(
      message: json['message'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'status': status,
    };
  }
}
