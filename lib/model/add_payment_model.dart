class AddPaymentModel {
  String? paymentID;
  String? message;
  int? status;

  AddPaymentModel({this.paymentID, this.message, this.status});

  AddPaymentModel.fromJson(Map<String, dynamic> json) {
    paymentID = json['PaymentID'] ?? "";
    message = json['message'] ?? "";
    status = json['status'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PaymentID'] = this.paymentID;
    data['message'] = this.message;
    data['status'] = this.status;
    return data;
  }
}
