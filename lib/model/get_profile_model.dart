//
// class GetProfileModel {
//   int? pageNumber;
//   int? pageSize;
//   bool? succeeded;
//   String? message;
//   int? status;
//   dynamic errors;
//   List<Data>? data;
//
//   GetProfileModel({
//     this.pageNumber,
//     this.pageSize,
//     this.succeeded,
//     this.message,
//     this.status,
//     this.errors,
//     this.data,
//   });
//
//   GetProfileModel.fromJson(Map<String, dynamic> json) {
//     pageNumber = json['pageNumber'];
//     pageSize = json['pageSize'];
//     succeeded = json['succeeded'];
//     message = json['message'];
//     status = json['status'];
//     errors = json['errors'];
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(Data.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> map = {};
//     map['pageNumber'] = pageNumber;
//     map['pageSize'] = pageSize;
//     map['succeeded'] = succeeded;
//     map['message'] = message;
//     map['status'] = status;
//     map['errors'] = errors;
//     if (data != null) {
//       map['data'] = data!.map((v) => v.toJson()).toList();
//     }
//     return map;
//   }
// }
//
// class Data {
//   int? userID;
//   String? name;
//   String? address;
//   String? birthDate;
//   String? mobileNo;
//   String? pincode;
//   String? profileImage;
//   String? userEmail;
//
//   Data({
//     this.userID,
//     this.name,
//     this.address,
//     this.birthDate,
//     this.mobileNo,
//     this.pincode,
//     this.profileImage,
//     this.userEmail,
//   });
//
//   Data.fromJson(Map<String, dynamic> json) {
//     userID = json['userID'];
//     name = json['name'] ?? '';
//     address = json['address'] ?? '';
//     birthDate = json['birthDate'] ?? '';
//     mobileNo = json['mobileNo'] ?? '';
//     pincode = json['pincode'] ?? '';
//     profileImage = json['profileImage'] ?? '';
//     userEmail = json['userEmail'] ?? '';
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> map = {};
//     map['userID'] = userID;
//     map['name'] = name;
//     map['address'] = address;
//     map['birthDate'] = birthDate;
//     map['mobileNo'] = mobileNo;
//     map['pincode'] = pincode;
//     map['profileImage'] = profileImage;
//     map['userEmail'] = userEmail;
//     return map;
//   }
// }
class GetProfileModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ProfileData>? data;

  GetProfileModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetProfileModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <ProfileData>[];
      json['data'].forEach((v) {
        data!.add(ProfileData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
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

class ProfileData {
  int? userID;
  String? firstName;
  String? lastName;
  String? mobileNo;
  String? email;
  String? image;

  ProfileData({
    this.userID,
    this.firstName,
    this.lastName,
    this.mobileNo,
    this.email,
    this.image,
  });

  ProfileData.fromJson(Map<String, dynamic> json) {
    userID = json['userID'];
    firstName = json['firstName'] ?? "";
    lastName = json['lastName'] ?? "";
    mobileNo = json['mobileNo'] ?? "";
    email = json['email'] ?? "";
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['userID'] = userID;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['mobileNo'] = mobileNo;
    data['email'] = email;
    data['image'] = image;
    return data;
  }
}
