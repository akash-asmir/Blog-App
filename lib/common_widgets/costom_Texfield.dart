import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ui_api_project/constants/All_colors.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final controller;
  final bool isPassword;
  final String? Function(String?)? validator;


  const CustomTextField({
    super.key,
    required this.hintText,
    required this.controller,
    this.isPassword = false,
    this.validator,

  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(


      style: TextStyle(color: AllColors.titleColor),
      controller: controller,
      obscureText: isPassword,

       validator : validator,

      decoration: InputDecoration(
        hintStyle: TextStyle(color: AllColors.textColor),
        hintText: hintText,
        filled: true,

        fillColor: AllColors.secondaryColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 5, vertical: 15),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        suffixIcon: isPassword ? Icon(Icons.looks) : null,




      ),
    );
  }
}
