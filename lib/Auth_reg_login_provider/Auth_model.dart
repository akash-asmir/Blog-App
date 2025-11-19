import 'dart:convert';

class UserAuthModel {
  final int id ;
  final String name ;
  final String email ;
  final String phone ;

  UserAuthModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone});


  factory UserAuthModel.fromjson( Map <String , dynamic> json){
    return UserAuthModel(
        id: json['id'],
        name: json['name'],
        email: json['email'],
        phone: json['phone']
    );
  }

}