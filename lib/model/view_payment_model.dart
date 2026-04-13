class ViewPaymentModel {
  Data? data;
  String? message;
  int? status;

  ViewPaymentModel({this.data, this.message, this.status});

  ViewPaymentModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
    data['status'] = this.status;
    return data;
  }
}

class Data {
  String? amount;
  String? companyID;
  String? companyName;
  String? image;
  String? paymentDate;
  String? paymentID;
  String? paymentMode;
  String? receiptNo;
  String? remarks;
  String? userName;

  Data(
      {this.amount,
      this.companyID,
      this.companyName,
      this.image,
      this.paymentDate,
      this.paymentID,
      this.paymentMode,
      this.receiptNo,
      this.remarks,
      this.userName});

  Data.fromJson(Map<String, dynamic> json) {
    amount = json['Amount'] ?? "";
    companyID = json['CompanyID'] ?? "";
    companyName = json['CompanyName'] ?? "";
    image = json['Image'] ?? "";
    paymentDate = json['PaymentDate'] ?? "";
    paymentID = json['PaymentID'] ?? "";
    paymentMode = json['PaymentMode'] ?? "";
    receiptNo = json['ReceiptNo'] ?? "";
    remarks = json['Remarks'] ?? "";
    userName = json['UserName'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Amount'] = this.amount;
    data['CompanyID'] = this.companyID;
    data['CompanyName'] = this.companyName;
    data['Image'] = this.image;
    data['PaymentDate'] = this.paymentDate;
    data['PaymentID'] = this.paymentID;
    data['PaymentMode'] = this.paymentMode;
    data['ReceiptNo'] = this.receiptNo;
    data['Remarks'] = this.remarks;
    data['UserName'] = this.userName;
    return data;
  }
}
