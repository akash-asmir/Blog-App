import 'package:flutter/material.dart';
import 'package:ui_api_project/All_Model_data/get_model.dart';
import 'package:ui_api_project/constants/All_colors.dart';
import 'package:ui_api_project/constants/All_sizes.dart';

class Bloges_Details extends StatelessWidget {
  // final String postId;
  final ProductModel product; //
  const Bloges_Details({super.key, required this.product});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

        backgroundColor: AllColors.themColor,
        appBar: AppBar(
        backgroundColor: AllColors.themColor,
        leading: const BackButton(color: Colors.white,),
        actions: [
          IconButton(onPressed: (){},
              icon: Icon(Icons.favorite_rounded,color: Colors.white,))
        ],

      ),
      // appBar: AppBar(title: Text(widget.postId),),

      body: ListView.builder(
        itemCount: 1,
          itemBuilder: (context, index){

          return SingleChildScrollView(
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 270,
                  color: Colors.white70,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 25),
                    child: Image.network(product.featuredImage),
                  ),
                ),
                SizedBox(height: 15,),
                Text(product.title,style: TextStyle(color: AllColors.titleColor,
                fontSize: 19),),
                SizedBox(height: 8,),

                ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(product.author.avatar),
                  ),
                  title: Text(product.author.name,style: TextStyle(
                      fontSize: AllSizes.maximamSize,
                  color: AllColors.titleColor),),
                ),
                SizedBox(height: 10,),
                
                Text(product.content,style: TextStyle(
                  color: AllColors.textColor, fontSize: AllSizes.maximamSize,
                ),
                ),


              ],

            ),
          );
          })

///scaffold
    );
  }
}
