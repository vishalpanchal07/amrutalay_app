import 'dart:io';

class PaymentDetailsAddModel {
  String? customerID;
  String? paymentDate;
  String? amount;
  String? remarks;
  String? paymentMode;
  File? SelectFile;

  PaymentDetailsAddModel(this.customerID, this.paymentDate, this.amount,
      this.remarks, this.paymentMode, this.SelectFile);
}
