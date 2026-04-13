// class SearchVisitModel {
//   List<Data>? data;
//   String? message;
//   int? status;
//
//   SearchVisitModel({this.data, this.message, this.status});
//
//   SearchVisitModel.fromJson(Map<String, dynamic> json) {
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
//         this.customerID,
//         this.managerUserID,
//         this.managerUserName,
//         this.endDate,
//         this.lat,
//         this.long,
//         this.startDate,
//         this.userID,
//         this.visitDetails,
//         this.visitID,
//         this.visitType});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     companyName = json['CompanyName'] ?? "";
//     customerID = json['CustomerID'] ?? "";
//     managerUserID = json['ManagerUserID'] ?? "";
//     managerUserName = json['ManagerUserName'] ?? "";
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
class SearchVisitModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<SearchVisitData>? data;

  SearchVisitModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  SearchVisitModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <SearchVisitData>[];
      json['data'].forEach((v) {
        data!.add(SearchVisitData.fromJson(v));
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

class SearchVisitData {
  int? visitEntryID;
  String? visitDate;
  String? visitDetails;
  String? visitEndDate;
  String? lat;
  String? long;
  String? visitTypeName;
  String? customerName;
  int? managerUserID;
  String? managerUsername;

  SearchVisitData({
    this.visitEntryID,
    this.visitDate,
    this.visitDetails,
    this.visitEndDate,
    this.lat,
    this.long,
    this.visitTypeName,
    this.customerName,
    this.managerUserID,
    this.managerUsername,
  });

  SearchVisitData.fromJson(Map<String, dynamic> json) {
    visitEntryID = json['visitEntryID'];
    visitDate = json['visitDate'];
    visitDetails = json['visitDetails'] ?? "";
    visitEndDate = json['visitEndDate'];
    lat = json['lat'];
    long = json['long'];
    visitTypeName = json['visitTypeName'] ?? "";
    customerName = json['customerName'] ?? "";
    managerUserID = json['managerUserID'] ;
    managerUsername = json['managerUsername'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['visitEntryID'] = visitEntryID;
    data['visitDate'] = visitDate;
    data['visitDetails'] = visitDetails;
    data['visitEndDate'] = visitEndDate;
    data['lat'] = lat;
    data['long'] = long;
    data['visitTypeName'] = visitTypeName;
    data['customerName'] = customerName;
    data['managerUserID'] = managerUserID;
    data['managerUsername'] = managerUsername;
    return data;
  }
}
