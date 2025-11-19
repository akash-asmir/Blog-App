import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:ui_api_project/All_Model_data/get_model.dart';

class ApiServices {
  final String baseUrl = 'https://api.zhndev.site/wp-json/blog-app/v1';

  Future<List<ProductModel>> fetchData() async {
                                       //print('fetchData() called');

    try{
      final response = await http.get(Uri.parse('$baseUrl/posts'),
      headers: {
        'Content-Type':'application/json',
        'Accept': 'application/json'
      },);

      if (response.statusCode == 200){
                                               //    print(response.body.toString());
        
        final jsondata = json.decode(response.body);
                                              //      print(jsondata);

        final List posts = jsondata['data']['posts'] as List;
        return posts.map((e)=> ProductModel.fromJson(e)).toList();

      }
      else{
        throw Exception('failed');
      }
    }catch(e){
      throw Exception('failed $e');

    }
  }


  }
