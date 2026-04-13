// class AddVisitImageModel {
//   String? message;
//   int? status;
//
//   AddVisitImageModel({this.message, this.status});
//
//   AddVisitImageModel.fromJson(Map<String, dynamic> json) {
//     message = json['message'] ?? "";
//     status = json['status'] ?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['message'] = this.message;
//     data['status'] = this.status;
//     return data;
//   }
// }
class AddVisitImageModel {
  AddVisitImageData? data;
  String? message;
  int? status;

  AddVisitImageModel({this.data, this.message, this.status});

  AddVisitImageModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? AddVisitImageData.fromJson(json['data']) : null;
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    if (data != null) {
      dataMap['data'] = data!.toJson();
    }
    dataMap['message'] = message;
    dataMap['status'] = status;
    return dataMap;
  }
}

class AddVisitImageData {
  int? visitEntryID;
  String? image;

  AddVisitImageData({this.visitEntryID, this.image});

  AddVisitImageData.fromJson(Map<String, dynamic> json) {
    visitEntryID = json['visitEntryID'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['visitEntryID'] = visitEntryID;
    dataMap['image'] = image;
    return dataMap;
  }
}
