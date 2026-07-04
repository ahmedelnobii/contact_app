import 'dart:io';

class Contact {
  File? userPhoto;
  String userName;
  String userGmail;
  String userNumber;
  Contact({
    required this.userName,
    required this.userGmail,
    required this.userNumber,
    this.userPhoto,
  });
}
