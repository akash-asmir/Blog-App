import 'package:flutter/material.dart';
import 'package:ui_api_project/common_widgets/costom_Texfield.dart';
import 'package:ui_api_project/constants/All_colors.dart';
import 'package:ui_api_project/constants/All_sizes.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  @override
  Widget build(BuildContext context) {

    final TextEditingController displayName = TextEditingController();
    final TextEditingController emailName = TextEditingController();
    final TextEditingController bioController = TextEditingController();

    return Scaffold(
      backgroundColor: AllColors.themColor,

      appBar: AppBar(
        title: Text('Edit Profile',style: TextStyle(fontSize: AllSizes.appbarSize,
            color: AllColors.titleColor),),
        backgroundColor: AllColors.themColor,
        leading: BackButton(color: Colors.white),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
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
        
            SizedBox(height: 25,),
        
            Padding(
              padding: const EdgeInsets.only(right: 260),
              child: Text('Display Name',style: TextStyle(color: AllColors.textColor),),
            ),
        
            Padding(
              padding: const EdgeInsets.all(23.0),
              child: CustomTextField(
                  hintText: 'Display Name',
                  controller: displayName),
            ),
        
          //  SizedBox(height: 20,),

            Padding(
              padding: const EdgeInsets.only(right: 315),
              child: Text('Email',style: TextStyle(color: AllColors.textColor),),
            ),
            Padding(
              padding: const EdgeInsets.all(23.0),
              child: CustomTextField(
                  hintText: 'Email',
                  controller: emailName),
            ),



            Padding(
              padding: const EdgeInsets.only(right: 331),
              child: Text('Bio',style: TextStyle(color: AllColors.textColor),),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25,
              vertical: 10),
              child: CustomTextField(
                hintText: '',
                  controller: bioController,
              ),
            ),

SizedBox(height: 90,),

            ElevatedButton(onPressed: (){},
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  backgroundColor: AllColors.primaryColor,
                  padding: EdgeInsets.symmetric(horizontal: 130),
                ),
                child: Text('Sava Changes')),


        
        
        
          ],
        ),
      ),


    );
  }
}
