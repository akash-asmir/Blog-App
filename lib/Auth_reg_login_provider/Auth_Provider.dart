import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ui_api_project/Auth_reg_login_provider/Auth_login_apiServices.dart';
import 'package:ui_api_project/Auth_reg_login_provider/Auth_model.dart';
import 'package:ui_api_project/Auth_reg_login_provider/auth_regter_apiServices.dart';

class AuthProvider extends ChangeNotifier {

  final authRegister = AuthApiRegister();
  final authLogin = AuthApiLogin();

  final box = GetStorage();

  bool _isLoading = false ;
  bool get isLoading => _isLoading ;

  UserAuthModel? _user ;
  String? _token ;

  UserAuthModel? get user => _user ;
  String? get token => _token ;

  Future <Map<String , dynamic>> register ({
    required String name ,
    required String email ,
    required String phone ,
    required String password ,
  }) async {
    _isLoading = true ;
    notifyListeners();

    final registerResponse = await authRegister.register(
        name: name,
        email: email,
        password: password,
        phone: phone
    );

    _isLoading = false ;
                                   //true
    if (registerResponse['success']) {//
      _user = registerResponse['user'];
      _token = registerResponse['token'];

      box.write('token', _token);
    }
    notifyListeners();
    return registerResponse ;
  }

  Future <bool> login ({
    required String email ,
    required String password ,
  }) async {
    _isLoading = true ;
    notifyListeners();

    final loginResponse = await authLogin.login(
        email: email,
        password: password
    );
    print('Login Response: $loginResponse');
    _isLoading = false ;

    if ( loginResponse['success'] ==true && loginResponse['token']!= null){
      _user = loginResponse['user'];
      _token = loginResponse['token'];
      box.write('token', _token);

      print('Stored token is : ${_token}');
      notifyListeners();
      return true;

    }else{
      notifyListeners();
      return false;
    }

  }

  void loadToken (){
    _token = box.read('token');
    notifyListeners();
  }

  void logout (){
    box.remove('token');
    _token = null ;
    notifyListeners();
  }

}