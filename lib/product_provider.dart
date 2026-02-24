import 'package:api_integrate/api_model.dart';
import 'package:api_integrate/api_services.dart';
import 'package:api_integrate/product_post_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProductProvider with ChangeNotifier{
  final TextEditingController titleController=TextEditingController();
  final TextEditingController priceController=TextEditingController();
  final TextEditingController categoryController=TextEditingController();
  final TextEditingController descriptionController=TextEditingController();
   final TextEditingController imageController=TextEditingController();
  List<ProductData> productData=[];

  getData() async{
    var data=await ApiServices.getProduct();
    print("Product Data not getting out of If");
    if(data!=null){
      productData=data;
      print("Product Data not getting");
      notifyListeners();
    }
  }

  postProduct(BuildContext context) async {
    ProductPostModel data = ProductPostModel(
      title: titleController.text,
      price: double.parse(priceController.text),
      category: categoryController.text,
      description: descriptionController.text,
      image: imageController.text,
    );

    var postData = await ApiServices.postProduct(data);

    if (postData != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Data Added Successfully")),
      );

      getData(); // 🔥 List refresh karo agar list screen me dikha rahe ho
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Data Not Added")),
      );
    }
  }