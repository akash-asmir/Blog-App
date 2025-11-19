import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:ui_api_project/Auth_reg_login_provider/Auth_model.dart';
import 'package:get_storage/get_storage.dart';

class AuthApiLogin{

  final box = GetStorage();


  final String baseUrl = 'https://api.zhndev.site/wp-json/blog-app/v1/auth/login';

  Future<Map<String, dynamic>> login(
      {
        required String email,
        required String password }) async{

    try{
      final response = await http.post(Uri.parse(baseUrl),
        headers: { 'Content-Type': 'application/json',
          'Accept': 'application/json'},
        body: jsonEncode({
          "email": email,
          "password": password,
        }),
      );
      print('response from : ${baseUrl}');
      print('Login response status: ${response.statusCode}');
      print('Login response body: ${response.body}');

      final data =  jsonDecode(response.body);

      if (response.statusCode == 200 && data["success"] == true){

        final token = data['data']['token'];
        final user =  UserAuthModel.fromjson(data['data']['user']);
        await box.write('token', token);

        return {
          'success': true,
          'message': 'Login Successfully',
          'token': token,
          'user': user,
        };
      }else {
        return {
          'success' : false,
          'message' : data['data']['message'] ?? "Invalid credentials"
        };
      }
    }catch(e){
      return {
        'success': false,
        'message': 'something went worrun: $e',
      };
    }
  }
}