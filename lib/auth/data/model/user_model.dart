import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserModel {
  final String? name;
  final String email;
  final String? phone;
  final String? password;
  final String? uid;

  UserModel({this.uid,this.password, this.name,required this.email, this.phone,});

  // to save user data into firebase collection
  Map<String,dynamic> toJson(){
    return {
      "uid" : uid,
      "name" : name,
      "email" : email,
      "phone" : phone,
    };

  }

// to fetch user data from firebase collection
 factory UserModel.fromJson (Map<String,dynamic> json){
    return UserModel(
        email: json["email"],
        name: json["name"],
        phone: json["phone"],
        uid: json["uid"],

    );
 }



}


