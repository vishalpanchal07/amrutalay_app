class ManagerAlongPersonModel {
  List<Data>? data;
  String? message;
  int? status;

  ManagerAlongPersonModel({this.data, this.message, this.status});

  ManagerAlongPersonModel.fromJson(Map<String, dynamic> json) {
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
  String? userID;
  String? userName;
  String? userType;

  Data({this.userID, this.userName, this.userType});

  Data.fromJson(Map<String, dynamic> json) {
    userID = json['UserID'] ?? "";
    userName = json['UserName'] ?? "";
    userType = json['UserType'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['UserID'] = this.userID;
    data['UserName'] = this.userName;
    data['UserType'] = this.userType;
    return data;
  }
}
