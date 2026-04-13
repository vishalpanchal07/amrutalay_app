class GetSalesModel {
  List<Data>? data;
  String? message;
  int? status;

  GetSalesModel({this.data, this.message, this.status});

  GetSalesModel.fromJson(Map<String, dynamic> json) {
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
  String? deliveryDate;
  String? salesDate;
  String? salesID;
  String? salesNo;
  String? userName;

  Data(
      {this.amount,
      this.companyName,
      this.deliveryDate,
      this.salesDate,
      this.salesID,
      this.salesNo,
      this.userName});

  Data.fromJson(Map<String, dynamic> json) {
    amount = json['Amount'] ?? "";
    companyName = json['CompanyName'] ?? "";
    deliveryDate = json['DeliveryDate'] ?? "";
    salesDate = json['SalesDate'] ?? "";
    salesID = json['SalesID'] ?? "";
    salesNo = json['SalesNo'] ?? "";
    userName = json['UserName'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Amount'] = this.amount;
    data['CompanyName'] = this.companyName;
    data['DeliveryDate'] = this.deliveryDate;
    data['SalesDate'] = this.salesDate;
    data['SalesID'] = this.salesID;
    data['SalesNo'] = this.salesNo;
    data['UserName'] = this.userName;
    return data;
  }
}
