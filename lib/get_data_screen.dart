import 'package:api_integrate/product_post_data_screen.dart';
import 'package:api_integrate/product_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GetDataScreen extends StatefulWidget {
  const GetDataScreen({super.key});

  @override
  State<GetDataScreen> createState() => _GetDataScreenState();
}

class _GetDataScreenState extends State<GetDataScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<ProductProvider>(context,listen: false).getData();
  }
  @override
  Widget build(BuildContext context) {
    var getData=Provider.of<ProductProvider>(context).productData;
    return Scaffold(
      appBar: AppBar(title: Text("Get Product Data"),actions: [
        TextButton(onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => ProductPostDataScreen(),));
        }, child: Text("Post"))
      ],),
      body: ListView.builder(
        itemCount: getData.length,
        itemBuilder: (context, index){
          var data=getData[index];
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Card(
            child: Padding(padding: EdgeInsets.all(10),child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(data.image!,height: 150,width: 150,),
                Text("Title :- ${data.title}"),
                Text("Price :- ${data.price}"),
                Text("Category :- ${data.category}"),
                Text("Description :- ${data.description}"),
              ],
            ),),
          ),
        );
      },),
    );
  }
}
