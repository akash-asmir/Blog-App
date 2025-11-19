import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ui_api_project/constants/All_colors.dart';
import 'package:ui_api_project/constants/All_sizes.dart';
import 'package:ui_api_project/get_api_setvices/provider_getdata.dart';
import 'package:ui_api_project/screens_page/bloges_details_page.dart';


class BlogsScreen extends StatefulWidget {
  const BlogsScreen({super.key});

  @override
  State<BlogsScreen> createState() => _BlogsScreenState();
}

class _BlogsScreenState extends State<BlogsScreen> {

  @override
  void initState() {
    super.initState();
    Future.microtask(()=> Provider.of<ProductProvider>(context, listen: false).fetchProducts());
  }

  @override
  Widget build(BuildContext context) {

    final providers = Provider.of<ProductProvider>(context);

    return Scaffold(
      backgroundColor: AllColors.themColor,
      appBar: AppBar(
        backgroundColor: AllColors.themColor,
        title: Text(
          'Blog',
          style: TextStyle(
            color: AllColors.titleColor,
            fontSize: AllSizes.appbarSize,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: AllColors.titleColor),
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: providers.products.length,

        itemBuilder: (context, index) {

         final Allproducts =providers.products[index];

          return GestureDetector(
            onTap:(){
              Navigator.push(
                context, MaterialPageRoute(
                builder: (_)=>Bloges_Details(
                  product: Allproducts
                  // postId: Allproducts.id.toString(),
                ),
              )
              );
            },
            child: Card(
              margin: EdgeInsets.symmetric(vertical: 7, horizontal: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),

              color: AllColors.themColor,

              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                         Text(Allproducts.categories.first,style: TextStyle(
                           fontSize: AllSizes.smallSize, color: AllColors.textColor,
                         ),),
                          SizedBox(height: 5,),

                          Text(Allproducts.title,
                          style: TextStyle(fontSize: AllSizes.maximamSize,fontWeight: FontWeight.bold,color: AllColors.titleColor),),
                          SizedBox(height: 5,),

                          Text(Allproducts.excerpt,style: TextStyle(
                              color: AllColors.textColor, fontSize: AllSizes.smallSize,
                          ),),
                        ],
                      ),
                    ),
                   SizedBox(width: 7,),

                   Container(
                     width: 115,height: 150,
                     decoration: BoxDecoration(
                       borderRadius: BorderRadius.circular(12),
                       image: DecorationImage(
                           image: NetworkImage(Allproducts.featuredImage),fit: BoxFit.cover),
                     ),
                   )
                   // ClipRRect(
                   //   borderRadius: BorderRadius.circular(10),
                   //   child: Image.network(Allproducts.featuredImage,
                   //     fit: BoxFit.cover,
                   //     height:50,
                   //     width: 50,
                   //   errorBuilder: (context,error, stackTreace)=> Container(
                   //     width: 60,height: 60,
                   //     child: Image.network(Allproducts.featuredImage),
                   //     //color: Colors.grey,
                   //
                   //   ),
                   //   ),
                   //
                   // )
                  ],
                ),
              ),
            ),
          );
        },
      ),

      // child: Card(
      //   margin: EdgeInsets.symmetric(
      //     vertical : 10, horizontal: 10,),
      //   shape: RoundedRectangleBorder(
      //     borderRadius: BorderRadius.circular(10)
      //   ),
      //   child: Row(
      //     children: [
      //       Expanded(
      //         child: Column(
      //           children: [
      //
      //           ],
      //         ),
      //       )
      //
      //
      //     ],
      //   ),
      // ),

      ////// Scaffold;
    );
  }
}
