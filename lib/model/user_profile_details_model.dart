import 'dart:io';

class UserProfileDetailsModel {
  String? Name;
  String? LastName;
  String? MobileNo;
  String? UserEmail;
  // String? BirthDate;
  // String? Address;
  // String? Pincode;
  File? SelectFile;


  UserProfileDetailsModel(this.Name, this.LastName,this.MobileNo, this.UserEmail,
    //  this.BirthDate, this.Address, this.Pincode,
      this.SelectFile
      );
}