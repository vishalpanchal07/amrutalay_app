class DeleteTreatmentFollowUpsModel {
  String? message;
  int? status;

  DeleteTreatmentFollowUpsModel({
    this.message,
    this.status,
  });

  factory DeleteTreatmentFollowUpsModel.fromJson(Map<String, dynamic> json) {
    return DeleteTreatmentFollowUpsModel(
      message: json['message'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "message": message,
      "status": status,
    };
  }
}
