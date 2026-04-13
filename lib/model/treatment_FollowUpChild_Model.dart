class TreatmentFollowupChildModel {
  String? coSrno;
  String? diseaseName;
  String? treatmentType;
  String? termsName;
  String? medicineDetails;
  String? followupDetails;
  String? followupDate;
  String? nextFollowupVisitDate;
 // Change from File? to dynamic

  TreatmentFollowupChildModel({
    this.coSrno,
    this.diseaseName,
    this.treatmentType,
    this.termsName,
    this.medicineDetails,
    this.followupDetails,
    this.followupDate,
    this.nextFollowupVisitDate,
  });
}