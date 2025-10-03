import 'dart:convert';

class UserModel {
  String? token;

  UserModel({
    this.token,
  });

  factory UserModel.fromRawJson(String str) =>
      UserModel.fromMap(json.decode(str));

  String toRawJson() => json.encode(toMap());

  factory UserModel.fromMap(Map<String, dynamic> json) => UserModel(
        token: json["token"],
      );

  Map<String, dynamic> toMap() => {
        "token": token,
      };
}
