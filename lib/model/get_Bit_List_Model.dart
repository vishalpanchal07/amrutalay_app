// class GetBitModel {
//   List<BitData>? data;
//   String? message;
//   int? status;
//
//   GetBitModel({this.data, this.message, this.status});
//
//   factory GetBitModel.fromJson(Map<String, dynamic> json) {
//     return GetBitModel(
//       data: json['data'] != null
//           ? List<BitData>.from(json['data'].map((x) => BitData.fromJson(x)))
//           : null,
//       message: json['message'],
//       status: json['status'],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'data': data?.map((x) => x.toJson()).toList(),
//       'message': message,
//       'status': status,
//     };
//   }
// }
//
// class BitData {
//   String? bit;
//
//   BitData({this.bit});
//
//   factory BitData.fromJson(Map<String, dynamic> json) {
//     return BitData(
//       bit: json['Bit'] ?? "",
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'Bit': bit,
//     };
//   }
// }
class GetBitModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<BitData>? data;

  GetBitModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetBitModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <BitData>[];
      json['data'].forEach((v) {
        data!.add(BitData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = {};
    dataMap['pageNumber'] = pageNumber;
    dataMap['pageSize'] = pageSize;
    dataMap['succeeded'] = succeeded;
    dataMap['message'] = message;
    dataMap['status'] = status;
    dataMap['errors'] = errors;
    if (data != null) {
      dataMap['data'] = data!.map((v) => v.toJson()).toList();
    }
    return dataMap;
  }
}

class BitData {
  String? bit;
  int? companyCount;
  int? visitedCompanyCount;
  int? notVisitedCompanyCount;

  BitData({this.bit, this.companyCount,this.visitedCompanyCount,this.notVisitedCompanyCount});

  BitData.fromJson(Map<String, dynamic> json) {
    bit = json['bit'] ?? "";
    companyCount = json['companyCount'];
    visitedCompanyCount = json['visitedCompanyCount'];
    notVisitedCompanyCount = json['notVisitedCompanyCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = {};
    dataMap['bit'] = bit;
    dataMap['companyCount'] = companyCount;
    dataMap['visitedCompanyCount'] = visitedCompanyCount;
    dataMap['notVisitedCompanyCount'] = notVisitedCompanyCount;
    return dataMap;
  }
}

