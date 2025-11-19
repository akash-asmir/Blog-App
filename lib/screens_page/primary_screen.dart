import 'package:flutter/material.dart';
import 'package:ui_api_project/constants/All_colors.dart';
import 'package:ui_api_project/constants/All_sizes.dart';
import 'package:ui_api_project/screens_page/login_page.dart';

class PrimaryScreen extends StatelessWidget {
  const PrimaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
               Expanded(
                 flex: 2,
                 child: Container(
                 // height: 320,
                  width: double.infinity,
                  child: Image.asset('assets/images/poster1.png',
                    fit: BoxFit.fill,
                  ),
                 ),
               ),

            Expanded(
              flex: 3,
              child: Container(
                color: AllColors.themColor,
                width: double.infinity,

                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text('Welcome to Your Personal',
                        style: TextStyle(fontSize: AllSizes.titleSize,
                          color: AllColors.titleColor,
                       ),),
                        Text('Blog Space',
                        style: TextStyle(fontSize: AllSizes.titleSize,
                        color: AllColors.titleColor),
                        ),
                        SizedBox(height: 15,),
                        Text('Discover articles, save your favorites, and engage',
                          style: TextStyle(fontSize: AllSizes.maximamSize,
                              color: AllColors.textColor),
                        ),
                        Text('with the community.',
                          style: TextStyle(fontSize: AllSizes.maximamSize,
                              color: AllColors.textColor),
                        ),
                        //SizedBox(height: 160,),

                        Padding(
                          padding: const EdgeInsets.only(top: 260),
                          child: ElevatedButton(onPressed: (){

                            Navigator.push(context,
                                MaterialPageRoute(builder: (_)=>LoginPage()));

                          }, style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)
                            ),
                            backgroundColor: AllColors.primaryColor,
                            padding: EdgeInsets.symmetric(horizontal: 160,

                            )
                          ),
                              child: Text('Get Started',style: TextStyle(
                            color: AllColors.titleColor,
                                fontSize: AllSizes.maximamSize,
                          ),)),
                        ),




                      ],
                    ),
                  ),
                ),



              ),
            ),

          ],
        ),
      ),//






    );//scaffold
  }
}
