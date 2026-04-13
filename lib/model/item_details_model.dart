import 'dart:io';

class ItemDetails {
  static double totalAmount = 0;
  String? ItemID;
  String? ItemName;
  String? BrandID;
  String? BrandName;
  double? Qty;
  double? Rate;
  double? Total;
  String? OrderImage;
  int? index;

  ItemDetails({
    this.ItemID,
    this.ItemName,
    this.BrandID,
    this.BrandName,
    this.Qty,
    this.Rate,
    this.Total,
    this.OrderImage,
    this.index,
  });
}
