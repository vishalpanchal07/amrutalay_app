class SearchPaymentModel {
  List<Data>? data;
  String? message;
  int? status;

  SearchPaymentModel({this.data, this.message, this.status});

  SearchPaymentModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = this.message;
    data['status'] = this.status;
    return data;
  }
}

class Data {
  String? amount;
  String? companyName;
  String? customerID;
  String? image;
  String? paymentDate;
  String? paymentID;
  String? paymentMode;
  String? receiptNo;
  String? remarks;
  String? userID;
  String? userName;

  Data(
      {this.amount,
        this.companyName,
        this.customerID,
        this.image,
        this.paymentDate,
        this.paymentID,
        this.paymentMode,
        this.receiptNo,
        this.remarks,
        this.userID,
        this.userName});

  Data.fromJson(Map<String, dynamic> json) {
    amount = json['Amount'] ?? "";
    companyName = json['CompanyName'] ?? "";
    customerID = json['CustomerID'] ?? "";
    image = json['Image'] ?? "";
    paymentDate = json['PaymentDate'] ?? "";
    paymentID = json['PaymentID'] ?? "";
    paymentMode = json['PaymentMode'] ?? "";
    receiptNo = json['ReceiptNo'] ?? "";
    remarks = json['Remarks'] ?? "";
    userID = json['UserID'] ?? "";
    userName = json['UserName'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Amount'] = this.amount;
    data['CompanyName'] = this.companyName;
    data['CustomerID'] = this.customerID;
    data['Image'] = this.image;
    data['PaymentDate'] = this.paymentDate;
    data['PaymentID'] = this.paymentID;
    data['PaymentMode'] = this.paymentMode;
    data['ReceiptNo'] = this.receiptNo;
    data['Remarks'] = this.remarks;
    data['UserID'] = this.userID;
    data['UserName'] = this.userName;
    return data;
  }
}