import 'dart:convert';

class User {
  final String? username;

  User({this.username});

  User copyWith({String? username}) =>
      User(username: username ?? this.username);

  factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory User.fromJson(Map<String, dynamic> json) =>
      User(username: json["username"]);

  Map<String, dynamic> toJson() => {"username": username};
}
