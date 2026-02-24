import 'dart:convert';
import 'package:api_integrate/api_model.dart';
import 'package:api_integrate/product_post_model.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  static Future<List<ProductData>?> getProduct() async {
    var response = await http.get(
      Uri.parse("https://fakestoreapi.com/products"),
    );

    if (response.statusCode == 200) {
      List body = jsonDecode(response.body);
      return body.map((e) => ProductData.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load data");
    }
  }

  static Future<ProductPostModel?> postProduct(Map<String,dynamic> data) async {
    var response = await http.post(
      Uri.parse("https://fakestoreapi.com/products"),
      body: data
    );

    if(response.statusCode ==201 || response.statusCode==200){
      dynamic body=jsonDecode(response.body);
      return ProductPostModel.fromJson(body);
    }else{
      throw Exception("Failed to post data");
    }
  }
}
