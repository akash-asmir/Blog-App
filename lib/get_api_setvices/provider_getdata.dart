import 'package:flutter/cupertino.dart';
import 'package:ui_api_project/All_Model_data/get_model.dart';
import 'package:ui_api_project/get_api_setvices/api_services.dart';

class ProductProvider with ChangeNotifier{

  final ApiServices _api = ApiServices();

  List<ProductModel> _products = [];
   bool _isLoading = false;

  List<ProductModel> get products => _products;
   bool get isLoading => _isLoading;


   Future<void> fetchProducts () async{
     _isLoading = true;
     notifyListeners();

     try{

       _products = await _api.fetchData();

     }
     catch(e){
       throw Exception('Error: $e');
     }
     finally{
       _isLoading = false;
       notifyListeners();

     }
   }

}