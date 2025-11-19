import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ui_api_project/Auth_reg_login_provider/Auth_Provider.dart';
import 'package:ui_api_project/common_widgets/costom_Texfield.dart';
import 'package:ui_api_project/constants/All_colors.dart';
import 'package:ui_api_project/constants/All_sizes.dart';
import 'package:ui_api_project/screens_page/home_blog_page.dart';
import 'package:ui_api_project/screens_page/register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final _fromKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      resizeToAvoidBottomInset: true,
      backgroundColor: AllColors.themColor,
      appBar: AppBar(
        leading: const BackButton(color: Colors.white),
        backgroundColor: AllColors.themColor,
        centerTitle: true,
        title: Text(
          'Sing in',
          style: TextStyle(
            color: AllColors.titleColor,
            fontSize: AllSizes.appbarSize,
          ),
        ),
      ),

      body: Consumer<AuthProvider>(
        builder: (context, provider, child) {
         return SafeArea(
            child: SingleChildScrollView(
              child: Form(
                key: _fromKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Welcome Back!',
                      style: TextStyle(
                        color: AllColors.titleColor,
                        fontSize: AllSizes.titleSize,
                      ),
                    ),

                    SizedBox(height: 16),

                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: CustomTextField(
                        hintText: 'Email  or username',
                        controller: emailController,
                        validator: (value){
                          if(value == null || value.isEmpty){
                            return "Email is required";
                          }
                          return null;
                        },
                      ),
                    ),

                    SizedBox(height: 5),

                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: CustomTextField(
                       // isPassword: true,

                        hintText: 'Password',
                        controller: passwordController,
                        validator: (value){
                          if(value == null || value.isEmpty){
                            return "Password is required";
                          }
                          return null;
                        },
                      ),
                    ),

                    SizedBox(height: 45),


                provider.isLoading? CircularProgressIndicator(): ElevatedButton( onPressed: () async {
                  if(_fromKey.currentState!.validate()){

                  final success = await  provider.login(
                        email: emailController.text.trim(),
                        password: passwordController.text.trim()
                    );

                  if(success){

                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text('Login Successfully')));

                      Navigator.pushReplacement(context, MaterialPageRoute(
                          builder: (_)=>HomePage()));

                    }else{
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text('Login failed')));
                    }
                  }

                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        backgroundColor: AllColors.primaryColor,
                        padding: EdgeInsets.symmetric(horizontal: 165),
                      ),
                      child: Text(
                        'Sing in',
                        style: TextStyle(
                          color: AllColors.titleColor,
                          fontSize: AllSizes.maximamSize,
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 340),
                      child: Text(
                        "Don't have an account? ",
                        style: TextStyle(
                          color: AllColors.titleColor,
                          fontSize: AllSizes.smallSize,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => RegisterPage()),
                        );
                      },
                      child: Text(
                        'Sing up',
                        style: TextStyle(
                          fontSize: AllSizes.smallSize,
                          color: AllColors.titleColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
      ),
    );
  }
}
