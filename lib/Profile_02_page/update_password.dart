import 'package:flutter/material.dart';
import 'package:ui_api_project/common_widgets/costom_Texfield.dart';
import 'package:ui_api_project/constants/All_colors.dart';
import 'package:ui_api_project/constants/All_sizes.dart';

class UpdatePassword extends StatefulWidget {
  const UpdatePassword({super.key});

  @override
  State<UpdatePassword> createState() => _UpdatePasswordState();
}

class _UpdatePasswordState extends State<UpdatePassword> {

  final TextEditingController currentPassword = TextEditingController();
  final TextEditingController NewPassWord = TextEditingController();
  final TextEditingController ConfirmPassword = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
backgroundColor: AllColors.themColor,
      appBar: AppBar(
        title: Text('Update Password',style: TextStyle(fontSize: AllSizes.appbarSize,
            color: AllColors.titleColor),),
        backgroundColor: AllColors.themColor,
        leading: BackButton(color: Colors.white),
        centerTitle: true,
      ),


      body: SingleChildScrollView(
          child: Column(
            children: [

              Padding(
                padding: const EdgeInsets.only(right: 230),
                child: Text('Current Password',style: TextStyle(color: AllColors.textColor),),
              ),


              Padding(
                padding: const EdgeInsets.all(23.0),
                child: CustomTextField(
                    hintText: 'Current Password',
                    controller: currentPassword),
              ),

              //  SizedBox(height: 20,),

              Padding(
                padding: const EdgeInsets.only(right: 245),
                child: Text('New Password',style: TextStyle(color: AllColors.textColor),),
              ),
              Padding(
                padding: const EdgeInsets.all(23.0),
                child: CustomTextField(
                    hintText: 'New Password',
                    controller: NewPassWord),
              ),



              Padding(
                padding: const EdgeInsets.only(right: 230),
                child: Text('Confirm Password',style: TextStyle(color: AllColors.textColor),),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25,
                    vertical: 10),
                child: CustomTextField(
                  hintText: 'Confirm Password',
                  controller: ConfirmPassword,
                ),
              ),

              SizedBox(height: 340,),

              ElevatedButton(onPressed: (){},
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    backgroundColor: AllColors.primaryColor,
                    padding: EdgeInsets.symmetric(horizontal: 130),
                  ),
                  child: Text('Update Password')),

            ],


          )),
    );
  }
}
