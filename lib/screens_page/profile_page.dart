import 'package:flutter/material.dart';
import 'package:ui_api_project/Profile_02_page/edit_profile.dart';
import 'package:ui_api_project/Profile_02_page/update_password.dart';
import 'package:ui_api_project/constants/All_colors.dart';
import 'package:ui_api_project/constants/All_sizes.dart';
import 'package:ui_api_project/screens_page/login_page.dart';

class PersonPage extends StatefulWidget {
  const PersonPage({super.key});

  @override
  State<PersonPage> createState() => _PersonPageState();
}

class _PersonPageState extends State<PersonPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AllColors.themColor,

      appBar: AppBar(
        title: Text('Profile',style: TextStyle(fontSize: AllSizes.appbarSize,
        color: AllColors.titleColor),),
        backgroundColor: AllColors.themColor,
        leading: BackButton(color: Colors.white),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){}, 
              icon: Icon(Icons.settings,color: Colors.white70,))
        ],
      ),

      
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 18,),
              Center(
                child: const CircleAvatar(
                  radius: 60,
                //  backgroundImage: AssetImage(''),
                ),
              ),
              SizedBox(height: 10,),
          
              Text('Asmir Alam',style: TextStyle(
                color: AllColors.titleColor,fontSize: AllSizes.titleSize,fontWeight: FontWeight.bold),),
          
          
              Text('akash@gmail.com',style: TextStyle(
                  color: AllColors.textColor,fontSize: AllSizes.maximamSize,),),
          
              Text('Developer',style: TextStyle(
                  color: AllColors.textColor,fontSize: AllSizes.maximamSize,),),
          
               Padding(
           padding: EdgeInsets.only(top: 23,right: 125),
           child: ElevatedButton.icon(onPressed: (){
             Navigator.push(context, MaterialPageRoute(builder: (_)=> EditProfile()));
           },
               style: ElevatedButton.styleFrom(backgroundColor: AllColors.themColor,
               padding: const EdgeInsets.symmetric(horizontal: 70)),
          
               icon: Icon(Icons.edit,color: Colors.white,),
               label: Padding(
                 padding: EdgeInsets.only(right: 35),
                 child: Text('Edit Profile',style: TextStyle(color: Colors.white,fontSize: AllSizes.maximamSize),),
               )),
               ),
          
          
              Padding(
                padding: const EdgeInsets.only(top: 7,right: 125),
                child: ElevatedButton.icon(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (_)=> UpdatePassword()));
                },
                    style: ElevatedButton.styleFrom(backgroundColor: AllColors.themColor,
                        padding: const EdgeInsets.symmetric(horizontal: 50)),
          
                    icon: Icon(Icons.looks, color:  Colors.white,),
                    label: Text('Update Password',style: TextStyle(color: Colors.white,fontSize: AllSizes.maximamSize),)),
              ),
          
              SizedBox(height: 280,),
          
              ElevatedButton(onPressed: (){
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_)=>LoginPage()), (route)=> false);
              },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    backgroundColor: AllColors.secondaryColor,
                    padding: EdgeInsets.symmetric(horizontal: 165),
                  ),
                  child: Text('Logout')),
          
          
          
          
          
            ],
          ),
        ),
      ),







      //scaffold
    );
  }
}
