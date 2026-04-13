class LoginModel {
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  LoginData? data;

  LoginModel({
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  LoginModel.fromJson(Map<String, dynamic> json) {
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    data = json['data'] != null ? LoginData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['succeeded'] = succeeded;
    map['message'] = message;
    map['status'] = status;
    map['errors'] = errors;
    if (data != null) {
      map['data'] = data!.toJson();
    }
    return map;
  }
}
class LoginData {
  String? result;
  String? message;
  int? userID;
  String? userName;
  String? firstName;
  String? lastName;
  String? mobileNo;
  String? email;
  String? image;
  int? status;
  String? jwtToken;

  LoginData({
    this.result,
    this.message,
    this.userID,
    this.userName,
    this.firstName,
    this.lastName,
    this.mobileNo,
    this.email,
    this.image,
    this.status,
    this.jwtToken,
  });

  LoginData.fromJson(Map<String, dynamic> json) {
    result = json['result'];
    message = json['message'];
    userID = json['userID'];
    userName = json['userName'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    mobileNo = json['mobileNo'];
    email = json['email'];
    image = json['image'];
    status = json['status'];
    jwtToken = json['jwtToken'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['result'] = result;
    map['message'] = message;
    map['userID'] = userID;
    map['userName'] = userName;
    map['firstName'] = firstName;
    map['lastName'] = lastName;
    map['mobileNo'] = mobileNo;
    map['email'] = email;
    map['image'] = image;
    map['status'] = status;
    map['jwtToken'] = jwtToken;
    return map;
  }
}
