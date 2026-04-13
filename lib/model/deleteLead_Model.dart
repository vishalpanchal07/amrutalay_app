class DeleteLeadModel {
  String? message;
  int? status;

  DeleteLeadModel({
    this.message,
    this.status,
  });

  factory DeleteLeadModel.fromJson(Map<String, dynamic> json) {
    return DeleteLeadModel(
      message: json['message'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() => {
    "message": message,
    "status": status,
  };
}
