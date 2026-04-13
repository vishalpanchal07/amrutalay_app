class AddLeadFollowUpModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<AddLeadFollowUpData>? data;

  AddLeadFollowUpModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  AddLeadFollowUpModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <AddLeadFollowUpData>[];
      json['data'].forEach((v) {
        data!.add(AddLeadFollowUpData.fromJson(v));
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

class AddLeadFollowUpData {
  int? returnValue;
  int? leadFollowUpID;

  AddLeadFollowUpData({this.returnValue, this.leadFollowUpID});

  AddLeadFollowUpData.fromJson(Map<String, dynamic> json) {
    returnValue = json['returnValue'];
    leadFollowUpID = json['leadFollowUpID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['returnValue'] = returnValue;
    map['leadFollowUpID'] = leadFollowUpID;
    return map;
  }
}
