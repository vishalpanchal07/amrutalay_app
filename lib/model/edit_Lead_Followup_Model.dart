class UpdateLeadFollowUpModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<UpdateLeadFollowUpData>? data;

  UpdateLeadFollowUpModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  UpdateLeadFollowUpModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <UpdateLeadFollowUpData>[];
      json['data'].forEach((v) {
        data!.add(UpdateLeadFollowUpData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['pageNumber'] = pageNumber;
    data['pageSize'] = pageSize;
    data['succeeded'] = succeeded;
    data['message'] = message;
    data['status'] = status;
    data['errors'] = errors;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class UpdateLeadFollowUpData {
  int? returnValue;
  int? leadFollowUpID;

  UpdateLeadFollowUpData({this.returnValue, this.leadFollowUpID});

  UpdateLeadFollowUpData.fromJson(Map<String, dynamic> json) {
    returnValue = json['returnValue'];
    leadFollowUpID = json['leadFollowUpID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['returnValue'] = returnValue;
    data['leadFollowUpID'] = leadFollowUpID;
    return data;
  }
}
