import 'dart:convert';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
  final String? docId;
  final String? userName;
  final String? userEmail;
  final String? userPassword;
  final String? createdAt;
  // final String? userImage;

  UserModel({
    this.docId,
    this.userName,
    this.userEmail,
    this.createdAt,
    this.userPassword,
    // this.userImage,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    docId: json["docId"],
    userPassword: json["userPassword"],
    userName: json["userName"],
    userEmail: json["userEmail"],
    createdAt: json["createdAt"],
    // userImage: json["userImage"],
  );

  Map<String, dynamic> toJson() => {
    "docId": docId,
    "userPassword": userPassword,
    "userName": userName,
    "userEmail": userEmail,
    "createdAt": createdAt,
    // "userImage": userImage,
  };
}
