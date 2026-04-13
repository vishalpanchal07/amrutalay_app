class DeleteLeadFollowUpModel {
  String? message;
  int? status;

  DeleteLeadFollowUpModel({
    this.message,
    this.status,
  });

  factory DeleteLeadFollowUpModel.fromJson(Map<String, dynamic> json) {
    return DeleteLeadFollowUpModel(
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
