// ignore_for_file: file_names, prefer_collection_literals, unnecessary_this
import 'package:flutter/cupertino.dart';

class SendAuth {
  final String email;
  final String password;

  SendAuth({@required this.email, @required this.password});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['email'] = email;
    data['password'] = password;
    return data;
  }
}

class RespAuth {
  User user;
  String token;

  RespAuth({@required this.user, @required this.token});

  RespAuth.fromJson(Map<String, dynamic> json) {
    user = (json['user'] != null ? User.fromJson(json['user']) : null);
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (this.user != null) {
      data['user'] = this.user.toJson();
    }
    data['token'] = this.token;
    return data;
  }
}

class User {
  int id;
  String name;

  User({
    @required this.id,
    @required this.name,
  });

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}

class RegisterAuth {
  final String name;
  final String email;
  final String password;
  final String passwordConfirmation;

  RegisterAuth(
      {@required this.name,
      @required this.email,
      @required this.password,
      @required this.passwordConfirmation});

  factory RegisterAuth.fromJson(Map<String, dynamic> json) => RegisterAuth(
      name: json['name'],
      email: json['email'],
      password: json['password'],
      passwordConfirmation: json['password_confirmation']);

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['name'] = this.name;
    data['email'] = this.email;
    data['password'] = this.password;
    data['password_confirmation'] = this.passwordConfirmation;
    return data;
  }
}
