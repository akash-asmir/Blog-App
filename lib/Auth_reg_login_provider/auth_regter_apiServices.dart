import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:ui_api_project/Auth_reg_login_provider/Auth_model.dart';


class AuthApiRegister{

  final String baseUrl = 'https://api.zhndev.site/wp-json/blog-app/v1/auth/register';
  
  Future<Map<String, dynamic>> register(
  { required String name,
     required String email,
     required String password,
     required String phone }) async{
    print('Api called');
    
    try{
      final response = await http.post(Uri.parse(baseUrl),
      headers: { 'Content-Type': 'application/json',
      'Accept': 'application/json'},
        body: jsonEncode({
          "name": name,
          "email": email,
          "password": password,
          "phone": phone,

          }),
      );

      print('response from : ${baseUrl}');
      print('Login response status: ${response.statusCode}');
      print('Login response body: ${response.body}');

      final data =  jsonDecode(response.body);

      if(response.statusCode == 200 || response.statusCode == 201){

        final user = UserAuthModel.fromjson(data['data']['user']);
        return ({
          "success" : true ,
          "user" : user ,
          "token" : data['data']['token'],
          "message" : data['message']
        });
      } else {
        String errorMessage = data['message'] ?? "Something went wrong";
        if (data['errors'] != null && data['errors'] is List) {
          errorMessage = data['errors'][0]['message'] ?? errorMessage;
        }
        return {
          "success" : false,
          "message" : errorMessage
        };
      }
      }catch(e){
      return {
        'success': false,
        'message': 'Network error: $e',
      };
    }
  }
}