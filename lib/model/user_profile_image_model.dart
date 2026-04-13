class AddUserProfileImageModel {
  ProfileImageData? data;
  String? message;
  int? status;

  AddUserProfileImageModel({this.data, this.message, this.status});

  AddUserProfileImageModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? ProfileImageData.fromJson(json['data']) : null;
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    if (data != null) map['data'] = data!.toJson();
    map['message'] = message;
    map['status'] = status;
    return map;
  }
}
class ProfileImageData {
  String? image;
  int? userID;

  ProfileImageData({this.image, this.userID});

  ProfileImageData.fromJson(Map<String, dynamic> json) {
    image = json['image'];
    userID = json['userID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['image'] = image;
    map['userID'] = userID;
    return map;
  }
}
