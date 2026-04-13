// class GetVisitListModel {
//   List<Data>? data;
//   String? message;
//   int? status;
//
//   GetVisitListModel({this.data, this.message, this.status});
//
//   GetVisitListModel.fromJson(Map<String, dynamic> json) {
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(new Data.fromJson(v));
//       });
//     }
//     message = json['message'];
//     status = json['status'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     data['message'] = this.message;
//     data['status'] = this.status;
//     return data;
//   }
// }
//
// class Data {
//   String? companyName;
//   String? customerID;
//   String? managerUserID;
//   String? managerUserName;
//   String? userName;
//   String? endDate;
//   String? lat;
//   String? long;
//   String? startDate;
//   String? userID;
//   String? visitDetails;
//   String? visitID;
//   String? visitType;
//
//   Data(
//       {this.companyName,
//       this.customerID,
//       this.managerUserID,
//       this.managerUserName,
//       this.userName,
//       this.endDate,
//       this.lat,
//       this.long,
//       this.startDate,
//       this.userID,
//       this.visitDetails,
//       this.visitID,
//       this.visitType});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     companyName = json['CompanyName'] ?? "";
//     customerID = json['CustomerID'] ?? "";
//     managerUserID = json['ManagerUserID'] ?? "";
//     managerUserName = json['ManagerUserName'] ?? "";
//     userName = json['UserName'] ?? "";
//     endDate = json['EndDate'] ?? "";
//     lat = json['Lat'] ?? "";
//     long = json['Long'] ?? "";
//     startDate = json['StartDate'] ?? "";
//     userID = json['UserID'] ?? "";
//     visitDetails = json['VisitDetails'] ?? "";
//     visitID = json['VisitID'] ?? "";
//     visitType = json['VisitType'] ?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['CompanyName'] = this.companyName;
//     data['CustomerID'] = this.customerID;
//     data['EndDate'] = this.endDate;
//     data['Lat'] = this.lat;
//     data['Long'] = this.long;
//     data['StartDate'] = this.startDate;
//     data['UserID'] = this.userID;
//     data['VisitDetails'] = this.visitDetails;
//     data['VisitID'] = this.visitID;
//     data['VisitType'] = this.visitType;
//     return data;
//   }
// }
class GetVisitListModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<VisitData>? data;

  GetVisitListModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetVisitListModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <VisitData>[];
      json['data'].forEach((v) {
        data!.add(VisitData.fromJson(v));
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

class VisitData {
  int? visitID;
  int? customerID;
  int? visitTypeID;
  String? userName;
  int? userId;
  String? startDate;
  String? visitDetails;
  String? endDate;
  String? lat;
  String? long;
  String? visitType;
  String? companyName;
  int? managerUserID;
  String? managerUsername;

  VisitData({
    this.visitID,
    this.customerID,
    this.visitTypeID,
    this.userName,
    this.userId,
    this.startDate,
    this.visitDetails,
    this.endDate,
    this.lat,
    this.long,
    this.visitType,
    this.companyName,
    this.managerUserID,
    this.managerUsername,
  });

  VisitData.fromJson(Map<String, dynamic> json) {
    visitID = json['visitID'] ;
    customerID = json['customerID'] ;
    visitTypeID = json['visitTypeID'] ;
    userName = json['userName'] ?? "";
    userId = json['userId'] ;
    startDate = json['startDate'] ?? "";
    visitDetails = json['visitDetails'] ?? "";
    endDate = json['endDate']  ?? "";
    lat = json['lat'] ;
    long = json['long']  ;
    visitType = json['visitType'] ?? "" ;
    companyName = json['companyName'] ?? "";
    managerUserID = json['managerUserID'];
    managerUsername = json['managerUsername'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['visitID'] = visitID;
    data['customerID'] = customerID;
    data['visitTypeID'] = visitTypeID;
    data['userName'] = userName;
    data['userId'] = userId;
    data['startDate'] = startDate;
    data['visitDetails'] = visitDetails;
    data['endDate'] = endDate;
    data['lat'] = lat;
    data['long'] = long;
    data['visitType'] = visitType;
    data['companyName'] = companyName;
    data['managerUserID'] = managerUserID;
    data['managerUsername'] = managerUsername;
    return data;
  }
}
