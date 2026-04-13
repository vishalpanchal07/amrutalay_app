class StateListModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  List<StateData>? data;

  StateListModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.data,
  });

  StateListModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    if (json['data'] != null) {
      data = <StateData>[];
      json['data'].forEach((v) {
        data!.add(StateData.fromJson(v));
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

    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class StateData {
  int? stateID;
  String? stateName;

  StateData({this.stateID, this.stateName});

  StateData.fromJson(Map<String, dynamic> json) {
    stateID = json['stateID'];
    stateName = json['stateName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['stateID'] = stateID;
    data['stateName'] = stateName;
    return data;
  }
}
