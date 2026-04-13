// class BrandMasterListModel {
//   List<Data>? data;
//   String? message;
//   int? status;
//
//   BrandMasterListModel({this.data, this.message, this.status});
//
//   BrandMasterListModel.fromJson(Map<String, dynamic> json) {
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(new Data.fromJson(v));
//       });
//     }
//     message = json['message'];
//     status = json['status'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     data['message'] = this.message;
//     data['status'] = this.status;
//     return data;
//   }
// }
//
// class Data {
//   String? brandID;
//   String? brandName;
//   String? itemId;
//   String? rate;
//
//   Data({this.brandID, this.brandName, this.itemId, this.rate});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     brandID = json['BrandID'] ?? "";
//     brandName = json['BrandName'] ?? "";
//     itemId = json['ItemId'] ?? "";
//     rate = json['Rate'] ?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['BrandID'] = this.brandID;
//     data['BrandName'] = this.brandName;
//     data['ItemId'] = this.itemId;
//     data['Rate'] = this.rate;
//     return data;
//   }
// }
class BrandMasterListModel {
  List<Data>? data;
  String? message;
  int? status;

  BrandMasterListModel({this.data, this.message, this.status});

  BrandMasterListModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    data['status'] = status;
    return data;
  }
}

class Data {
  String? brandId;
  String? brandName;
  String? itemID;
  String? rate;

  Data({this.brandId, this.brandName, this.itemID, this.rate});

  Data.fromJson(Map<String, dynamic> json) {
    brandId = json['brandId']?.toString() ?? "";
    brandName = json['brandName'] ?? "";
    itemID = json['itemID']?.toString() ?? "";
    rate = json['rate']?.toString() ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['brandId'] = brandId;
    data['brandName'] = brandName;
    data['itemID'] = itemID;
    data['rate'] = rate;
    return data;
  }
}
