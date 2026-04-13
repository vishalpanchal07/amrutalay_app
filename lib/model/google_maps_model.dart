// class GoogleMapsModel {
//   List<Data>? data;
//   String? message;
//   int? status;
//
//   GoogleMapsModel({this.data, this.message, this.status});
//
//   GoogleMapsModel.fromJson(Map<String, dynamic> json) {
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(new Data.fromJson(v));
//       });
//     }
//     message = json['message'];
//     status = json['status'];
//   }
// }
//
// class Data {
//   List<EndLocations>? endLocations;
//   List<StartLocations>? startLocations;
//
//   Data({this.endLocations, this.startLocations});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     if (json['EndLocations'] != null) {
//       endLocations = <EndLocations>[];
//       json['EndLocations'].forEach((v) {
//         endLocations!.add(new EndLocations.fromJson(v));
//       });
//     }
//     if (json['StartLocations'] != null) {
//       startLocations = <StartLocations>[];
//       json['StartLocations'].forEach((v) {
//         startLocations!.add(new StartLocations.fromJson(v));
//       });
//     }
//   }
// }
//
// class EndLocations {
//   String? endLat;
//   String? endLng;
//   String? endTime;
//   String? visitid;
//
//   EndLocations({this.endLat, this.endLng, this.endTime, this.visitid});
//
//   EndLocations.fromJson(Map<String, dynamic> json) {
//     endLat = json['EndLat'];
//     endLng = json['EndLng'];
//     endTime = json['EndTime'];
//     visitid = json['Visitid'];
//   }
// }
//
// class StartLocations {
//   String? lat;
//   String? lng;
//   String? startTime;
//   String? visitid;
//
//   StartLocations({this.lat, this.lng, this.startTime, this.visitid});
//
//   StartLocations.fromJson(Map<String, dynamic> json) {
//     lat = json['Lat'];
//     lng = json['Lng'];
//     startTime = json['StartTime'];
//     visitid = json['Visitid'];
//   }
// }
class GoogleMapsModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<GoogleMapsData>? data;

  GoogleMapsModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory GoogleMapsModel.fromJson(Map<String, dynamic> json) {
    return GoogleMapsModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<GoogleMapsData>.from(
          json['data'].map((x) => GoogleMapsData.fromJson(x)))
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'pageNumber': pageNumber,
    'pageSize': pageSize,
    'succeeded': succeeded,
    'message': message,
    'status': status,
    'errors': errors,
    'data': data != null
        ? List<dynamic>.from(data!.map((x) => x.toJson()))
        : null,
  };
}

class GoogleMapsData {
  int? employeeId;
  String? lat;
  String? long;
  String? endLat;
  String? endLong;
  int? visitEntryID;
  String? startTime;
  String? endTime;

  GoogleMapsData({
    this.employeeId,
    this.lat,
    this.long,
    this.endLat,
    this.endLong,
    this.visitEntryID,
    this.startTime,
    this.endTime,
  });

  factory GoogleMapsData.fromJson(Map<String, dynamic> json) {
    return GoogleMapsData(
      employeeId: json['employeeId'],
      lat: json['lat'],
      long: json['long'],
      endLat: json['endLat'],
      endLong: json['endLong'],
      visitEntryID: json['visitEntryID'],
      startTime: json['startTime'],
      endTime: json['endTime'],
    );
  }

  Map<String, dynamic> toJson() => {
    'employeeId': employeeId,
    'lat': lat,
    'long': long,
    'endLat': endLat,
    'endLong': endLong,
    'visitEntryID': visitEntryID,
    'startTime': startTime,
    'endTime': endTime,
  };
}
