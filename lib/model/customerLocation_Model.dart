// class CustomerLocationModel {
//   List<CustomerData>? data;
//   String? message;
//   int? status;
//
//   CustomerLocationModel({this.data, this.message, this.status});
//
//   factory CustomerLocationModel.fromJson(Map<String, dynamic> json) {
//     return CustomerLocationModel(
//       data: json['data'] != null
//           ? List<CustomerData>.from(
//           json['data'].map((x) => CustomerData.fromJson(x)))
//           : null,
//       message: json['message'],
//       status: json['status'],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'data': data != null ? data!.map((x) => x.toJson()).toList() : [],
//       'message': message,
//       'status': status,
//     };
//   }
// }
//
// class CustomerData {
//   String? comId;
//   List<CustomerLocation>? customerLocations;
//
//   CustomerData({this.comId, this.customerLocations});
//
//   factory CustomerData.fromJson(Map<String, dynamic> json) {
//     return CustomerData(
//       comId: json['ComId'],
//       customerLocations: json['CustomerLocations'] != null
//           ? List<CustomerLocation>.from(json['CustomerLocations']
//           .map((x) => CustomerLocation.fromJson(x)))
//           : null,
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'ComId': comId,
//       'CustomerLocations': customerLocations != null
//           ? customerLocations!.map((x) => x.toJson()).toList()
//           : [],
//     };
//   }
// }
//
// class CustomerLocation {
//   String? comId;
//   String? inTime;
//   String? lat;
//   String? lng;
//
//   CustomerLocation({this.comId, this.inTime, this.lat, this.lng});
//
//   factory CustomerLocation.fromJson(Map<String, dynamic> json) {
//     return CustomerLocation(
//       comId: json['ComId'] ?? "",
//       inTime: json['InTime'] ?? "",
//       lat: json['Lat'] ?? "",
//       lng: json['Lng'] ?? "",
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'ComId': comId,
//       'InTime': inTime,
//       'Lat': lat,
//       'Lng': lng,
//     };
//   }
// }

class CustomerLocationModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<CustomerLocationData>? data;

  CustomerLocationModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  CustomerLocationModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <CustomerLocationData>[];
      json['data'].forEach((v) {
        data!.add(CustomerLocationData.fromJson(v));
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

class CustomerLocationData {
  int? employeeId;
  dynamic lat;
  dynamic long;
  int? comId;
  dynamic inTime;

  CustomerLocationData({
    this.employeeId,
    this.lat,
    this.long,
    this.comId,
    this.inTime,
  });

  CustomerLocationData.fromJson(Map<String, dynamic> json) {
    employeeId = json['employeeId'];
    lat = json['lat'];
    long = json['long'];
    comId = json['comId'];
    inTime = json['inTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['employeeId'] = employeeId;
    data['lat'] = lat;
    data['long'] = long;
    data['comId'] = comId;
    data['inTime'] = inTime;
    return data;
  }
}
