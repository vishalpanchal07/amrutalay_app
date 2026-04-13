class CurrentMonthDashboardModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  DashboardData? data;

  CurrentMonthDashboardModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory CurrentMonthDashboardModel.fromJson(Map<String, dynamic> json) {
    return CurrentMonthDashboardModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null ? DashboardData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'pageNumber': pageNumber,
    'pageSize': pageSize,
    'succeeded': succeeded,
    'message': message,
    'status': status,
    'errors': errors,
    'data': data?.toJson(),
  };
}

class DashboardData {
  List<Leads>? leads;
  List<PatientTreatments>? patientTreatments;

  DashboardData({this.leads, this.patientTreatments});

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    return DashboardData(
      leads: json['leads'] != null
          ? (json['leads'] as List).map((e) => Leads.fromJson(e)).toList()
          : null,
      patientTreatments: json['patientTreatments'] != null
          ? (json['patientTreatments'] as List)
          .map((e) => PatientTreatments.fromJson(e))
          .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'leads': leads?.map((e) => e.toJson()).toList(),
    'patientTreatments':
    patientTreatments?.map((e) => e.toJson()).toList(),
  };
}

class Leads {
  int? todaysLead;
  int? todaysLeadFollowup;
  int? overDueLeadFollowup;

  Leads({this.todaysLead, this.todaysLeadFollowup, this.overDueLeadFollowup});

  factory Leads.fromJson(Map<String, dynamic> json) {
    return Leads(
      todaysLead: json['todaysLead'],
      todaysLeadFollowup: json['todaysLeadFollowup'],
      overDueLeadFollowup: json['overDueLeadFollowup'],
    );
  }

  Map<String, dynamic> toJson() => {
    'todaysLead': todaysLead,
    'todaysLeadFollowup': todaysLeadFollowup,
    'overDueLeadFollowup': overDueLeadFollowup,
  };
}

class PatientTreatments {
  int? todaysPatientTreatment;

  PatientTreatments({this.todaysPatientTreatment});

  factory PatientTreatments.fromJson(Map<String, dynamic> json) {
    return PatientTreatments(
      todaysPatientTreatment: json['todaysPatientTreatment'],
    );
  }

  Map<String, dynamic> toJson() => {
    'todaysPatientTreatment': todaysPatientTreatment,
  };
}
