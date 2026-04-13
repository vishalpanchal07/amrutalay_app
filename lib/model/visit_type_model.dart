class VisitTypeModel {
  List<Data>? data;
  String? message;
  int? status;

  VisitTypeModel({this.data, this.message, this.status});

  VisitTypeModel.fromJson(Map<String, dynamic> json) {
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
  String? visitTypeID;
  String? visitTypeName;

  Data({this.visitTypeID, this.visitTypeName});

  Data.fromJson(Map<String, dynamic> json) {
    visitTypeID = json['VisitTypeID'] ?? "";
    visitTypeName = json['VisitTypeName'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['VisitTypeID'] = this.visitTypeID;
    data['VisitTypeName'] = this.visitTypeName;
    return data;
  }
}