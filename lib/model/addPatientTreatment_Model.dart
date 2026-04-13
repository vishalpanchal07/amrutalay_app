// class AddPatientTreatmentModel {
//   int? pageNumber;
//   int? pageSize;
//   bool? succeeded;
//   String? message;
//   int? status;
//   dynamic errors;
//   List<AddTreatmentData>? data;
//
//   AddPatientTreatmentModel({
//     this.pageNumber,
//     this.pageSize,
//     this.succeeded,
//     this.message,
//     this.status,
//     this.errors,
//     this.data,
//   });
//
//   AddPatientTreatmentModel.fromJson(Map<String, dynamic> json) {
//     pageNumber = json['pageNumber'];
//     pageSize = json['pageSize'];
//     succeeded = json['succeeded'];
//     message = json['message'];
//     status = json['status'];
//     errors = json['errors'];
//
//     if (json['data'] != null) {
//       data = <AddTreatmentData>[];
//       json['data'].forEach((v) {
//         data!.add(AddTreatmentData.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> map = <String, dynamic>{};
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
// class AddTreatmentData {
//   int? returnValue;
//   int? treatID;
//
//   AddTreatmentData({
//     this.returnValue,
//     this.treatID,
//   });
//
//   AddTreatmentData.fromJson(Map<String, dynamic> json) {
//     returnValue = json['returnValue'];
//     treatID = json['treatID'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> map = <String, dynamic>{};
//     map['returnValue'] = returnValue;
//     map['treatID'] = treatID;
//     return map;
//   }
// }
import 'dart:convert';

class AddPatientTreatmentModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<TreatmentInsertData>? data;

  AddPatientTreatmentModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory AddPatientTreatmentModel.fromJson(Map<String, dynamic> json) =>
      AddPatientTreatmentModel(
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        succeeded: json["succeeded"],
        message: json["message"],
        status: json["status"],
        errors: json["errors"],
        data: json["data"] == null
            ? []
            : List<TreatmentInsertData>.from(
            json["data"].map((x) => TreatmentInsertData.fromJson(x))),
      );
}

class TreatmentInsertData {
  int? returnValue;
  int? treatID;
  List<ChildIDs>? childIDs;

  TreatmentInsertData({
    this.returnValue,
    this.treatID,
    this.childIDs,
  });

  factory TreatmentInsertData.fromJson(Map<String, dynamic> json) {
    // childIDs comes as STRING → must decode
    List<ChildIDs> parsedList = [];

    if (json["childIDs"] != null && json["childIDs"].toString().isNotEmpty) {
      var raw = json["childIDs"].toString();

      try {
        var decoded = jsonDecode(raw);
        parsedList =
        List<ChildIDs>.from(decoded.map((x) => ChildIDs.fromJson(x)));
      } catch (e) {
        print("ChildIDs parsing error: $e");
      }
    }

    return TreatmentInsertData(
      returnValue: json["returnValue"],
      treatID: json["treatID"],
      childIDs: parsedList,
    );
  }
}

class ChildIDs {
  int? childID;
  int? srNo;

  ChildIDs({this.childID, this.srNo});

  factory ChildIDs.fromJson(Map<String, dynamic> json) => ChildIDs(
    childID: json["ChildID"],
    srNo: json["SrNo"],
  );
}
