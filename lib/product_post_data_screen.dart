import 'package:api_integrate/product_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductPostDataScreen extends StatefulWidget {
  const ProductPostDataScreen({super.key});

  @override
  State<ProductPostDataScreen> createState() => _ProductPostDataScreenState();
}

class _ProductPostDataScreenState extends State<ProductPostDataScreen> {
  @override
  Widget build(BuildContext context) {
    var postData = Provider.of<ProductProvider>(context);
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: postData.titleController,
                decoration: InputDecoration(hintText: "Title"),
              ),
              SizedBox(height: 10,),
              TextField(
                controller: postData.priceController,
                decoration: InputDecoration(hintText: "Price"),
              ),
              SizedBox(height: 10,),

              TextField(
                controller: postData.categoryController,
                decoration: InputDecoration(hintText: "Category"),
              ),
              SizedBox(height: 10,),

              TextField(
                controller: postData.descriptionController,
                decoration: InputDecoration(hintText: "Description"),
              ),
              SizedBox(height: 10,),

              TextField(
                controller: postData.imageController,
                decoration: InputDecoration(hintText: "Image"),
              ),
              SizedBox(height: 16,),
              ElevatedButton(onPressed:  () {
                postData.postProduct(context);
              }, child: Text("Submit Data"))
            ],
          ),
        ),
      ),
    );
  }
}
