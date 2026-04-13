// import 'dart:io';
//
// class TreatmentChildModel {
//   String? CoSrno;
//   String? TreatmentID;
//   String? TreatmentName;
//   String? TermsID;
//   String? TermsName;
//   String? Remarks;
//   String? DiseaseName;
//   String? Duration;
//   String? ReminderDate;
//   File? FileUpload;
//
//   TreatmentChildModel({
//     this.CoSrno,
//     this.TreatmentID,
//     this.TreatmentName,
//     this.TermsID,
//     this.TermsName,
//     this.Remarks,
//     this.DiseaseName,
//     this.Duration,
//     this.ReminderDate,
//     this.FileUpload,
//   });
// }
class TreatmentChildModel {
  String? CoSrno;
  String? DiseaseName;
  String? DiseaseID;
  String? TreatmentName;
  String? TreatmentID;
  String? TermsName;
  String? TermsID;
  String? Duration;
  String? ReminderDate;
  String? Remarks;
  dynamic FileUpload; // Change from File? to dynamic

  TreatmentChildModel({
    this.CoSrno,
    this.DiseaseName,
    this.DiseaseID,
    this.TreatmentName,
    this.TreatmentID,
    this.TermsName,
    this.TermsID,
    this.Duration,
    this.ReminderDate,
    this.Remarks,
    this.FileUpload,
  });
}