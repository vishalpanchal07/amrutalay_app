import 'dart:io';

class ExpenseDetailsAddModel {
  String? customerID;
  String? expenseDate;
  String? expenseTypeID;
  String? expenseDetail;

  String? amount;
  File? SelectFile;

  ExpenseDetailsAddModel(this.customerID, this.expenseDate, this.expenseTypeID, this.expenseDetail,  this.amount, this.SelectFile);
}