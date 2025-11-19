import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:ui_api_project/constants/All_colors.dart';
import 'package:ui_api_project/screens_page/Blogmarks_page.dart';
import 'package:ui_api_project/screens_page/blogs_screen.dart';
import 'package:ui_api_project/screens_page/profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<IconData> icons = [Icons.home, Icons.bookmark, Icons.person];
  List<Widget> pages = [BlogsScreen(), BlogmarksPage(), PersonPage()];
  int currentIndex = 0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   backgroundColor: AllColors.themColor,
      //   title: Text('Blog',style: TextStyle(
      //     color: AllColors.titleColor,fontSize: AllSizes.appbarSize
      //   ),),
      //   centerTitle: true,
      // ),
      body: pages[currentIndex],

      bottomNavigationBar: AnimatedBottomNavigationBar(
        gapLocation: GapLocation.none,

        icons: icons,
        activeIndex: currentIndex,
        backgroundColor: AllColors.secondaryColor,
        onTap: (Index) {
          setState(() {
            currentIndex = Index;
          });
        },
      ),
    );
  }
}
