import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ui_api_project/Auth_reg_login_provider/Auth_Provider.dart';
import 'package:ui_api_project/common_widgets/costom_Texfield.dart';
import 'package:ui_api_project/constants/All_colors.dart';
import 'package:ui_api_project/constants/All_sizes.dart';
import 'package:ui_api_project/screens_page/home_blog_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  final _formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController usernameController  = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController phoneController = TextEditingController();



  @override
  Widget build(BuildContext context) {

    //final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(

      resizeToAvoidBottomInset: true,
      backgroundColor: AllColors.themColor,
      appBar: AppBar(
        leading: const BackButton(color: Colors.white,),
        backgroundColor: AllColors.themColor,
        centerTitle: true,
        title: Text('Create Account',
          style: TextStyle(color: AllColors.titleColor,
            fontSize: AllSizes.appbarSize,
          ),),
      ),



      body: Consumer<AuthProvider>(
        builder: (context, provider, child) {
          return SafeArea(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 15, left: 16),
                      child: Text('Username',
                        style: TextStyle(color: AllColors.titleColor,
                            fontSize: AllSizes.maximamSize),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: CustomTextField(
                          hintText: 'Enter  your username',
                          controller: usernameController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Username is required";
                            }
                            return null;
                          }

                      ),

                    ),

                    Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: Text('Email', style: TextStyle(
                        color: AllColors.titleColor, fontSize: AllSizes
                          .maximamSize,
                      ),),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: CustomTextField(
                          hintText: 'Email',
                          controller: emailController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Email is required";
                            }
                            return null;
                          }
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: Text('Phone', style: TextStyle(
                        color: AllColors.titleColor, fontSize: AllSizes
                          .maximamSize,
                      ),),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: CustomTextField(
                          hintText: 'Phone Number',
                          controller: phoneController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Phone is required";
                            }
                            return null;
                          }
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: Text('Password', style: TextStyle(
                        color: AllColors.titleColor, fontSize: AllSizes
                          .maximamSize,
                      ),),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: CustomTextField(
                        //isPassword: true,

                          hintText: 'Enter your password',
                          controller: passwordController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Password is required";
                            }
                            return null;
                          }
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: Text('Confirm Password', style: TextStyle(
                        color: AllColors.titleColor, fontSize: AllSizes
                          .maximamSize,
                      ),),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: CustomTextField(
                        //  isPassword: true,

                        hintText: 'Enter your confirm password',
                        controller: confirmPasswordController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Confirm password is required";
                          }
                          if (value != passwordController.text) {
                            return "Passwords do not match";
                          }
                          return null;
                        },

                      ),
                    ),

                    //////
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 45, horizontal: 10),
                    child: Column(
                      children: [
                        if(provider.token!= null)/// Na dele o kico hobe na ..
                          Text("Token: ${provider.token}"),/// ata just Ui tey token chack korar jonno

                        provider.isLoading? CircularProgressIndicator(): ElevatedButton(onPressed: () async {
                          if (_formKey.currentState!.validate()) {

                              provider.register(
                              name: usernameController.text.trim(),
                              email: emailController.text.trim(),
                              phone: phoneController.text.trim(),
                              password: passwordController.text.trim(),
                            );
                            if (provider.token != null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(
                                      "Account Create Successfully"),));

                              Navigator.pushReplacement(context,MaterialPageRoute(
                                  builder: (_) => HomePage()));

                            }else{
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registration failed')));
                            }
                          }
                      }, style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)
                          ),
                          backgroundColor: AllColors.primaryColor,
                          padding: EdgeInsets.symmetric(horizontal: 165,

                          ),
                      ),
                          child: Text('Register', style: TextStyle(
                            color: AllColors.titleColor,
                            fontSize: AllSizes.maximamSize,
                          ),
                          ),
                    ),
                   ],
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
