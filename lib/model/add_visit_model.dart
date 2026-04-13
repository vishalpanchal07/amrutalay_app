// class AddVisitModel {
//   String? message;
//   String? visitEntryID;
//   int? status;
//
//   AddVisitModel({this.message, this.visitEntryID, this.status});
//
//   AddVisitModel.fromJson(Map<String, dynamic> json) {
//     message = json['message'];
//     status = json['status'];
//     visitEntryID = json['VisitEntryID'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['message'] = this.message;
//     data['status'] = this.status;
//     return data;
//   }
// }
class AddVisitModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<Data>? data;

  AddVisitModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  AddVisitModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['pageNumber'] = pageNumber;
    map['pageSize'] = pageSize;
    map['succeeded'] = succeeded;
    map['message'] = message;
    map['status'] = status;
    map['errors'] = errors;
    if (data != null) {
      map['data'] = data!.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Data {
  int? visitEntryID;

  Data({this.visitEntryID});

  Data.fromJson(Map<String, dynamic> json) {
    visitEntryID = json['visitEntryID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['visitEntryID'] = visitEntryID;
    return map;
  }
}
