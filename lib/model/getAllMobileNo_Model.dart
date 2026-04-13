class GetAllMobileNoModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<MobileData>? data;

  GetAllMobileNoModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory GetAllMobileNoModel.fromJson(Map<String, dynamic> json) {
    return GetAllMobileNoModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<MobileData>.from(
          json['data'].map((x) => MobileData.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'succeeded': succeeded,
      'message': message,
      'status': status,
      'errors': errors,
      'data': data != null
          ? List<dynamic>.from(data!.map((x) => x.toJson()))
          : [],
    };
  }
}

class MobileData {
  String? mobileNo;

  MobileData({this.mobileNo});

  factory MobileData.fromJson(Map<String, dynamic> json) {
    return MobileData(
      mobileNo: json['mobileNo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'mobileNo': mobileNo,
    };
  }
}
