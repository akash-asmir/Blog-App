import 'package:flutter/material.dart';
import 'package:ui_api_project/common_widgets/costom_Texfield.dart';
import 'package:ui_api_project/constants/All_colors.dart';
import 'package:ui_api_project/constants/All_sizes.dart';

class BlogmarksPage extends StatefulWidget {
  const BlogmarksPage({super.key});

  @override
  State<BlogmarksPage> createState() => _BlogmarksPageState();
}

class _BlogmarksPageState extends State<BlogmarksPage> {

  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AllColors.themColor,
      appBar: AppBar(
        backgroundColor: AllColors.themColor,
        leading: BackButton(color: Colors.white,),
        title: Text("Bookmarks",style:
        TextStyle(color: AllColors.titleColor,
        fontSize: AllSizes.appbarSize),),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: CustomTextField(
            hintText: 'Search',
            controller: searchController),

      ),

    );
  }
}
