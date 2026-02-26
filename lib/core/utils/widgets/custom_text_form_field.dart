import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.textInputType,
    required this.hintText,
    this.suffixIcon,
    this.onSaved,
    this.obscurePassword = false,
    this.prifixIcon,
    this.onChanged,
    this.controller,
  });

  final TextInputType textInputType;
  final String hintText;
  final Widget? suffixIcon;
  final void Function(String?)? onSaved;
  final bool obscurePassword;
  final Widget? prifixIcon;
  final void Function(String)? onChanged;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: TextStyle(color: Colors.black),
      cursorColor: Colors.black,
      controller: controller,
      onChanged: onChanged,
      obscureText: obscurePassword,
      onSaved: onSaved,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Field Required";
        }
        return null;
      },
      keyboardType: textInputType,
      decoration: InputDecoration(
        errorStyle: TextStyle(color: Colors.red),
        fillColor: Colors.white,
        filled: true,
        labelStyle: TextStyle(color: Colors.black),
        suffixIcon: suffixIcon,
        suffixIconColor: Colors.black,
        prefixIconColor: Colors.black,
        prefixIcon: prifixIcon,
        prefixIconConstraints: const BoxConstraints(
          minWidth: 50, // 👈 المساحة الكلية المخصصة للأيقونة
          minHeight: 50,
        ),
        hintText: hintText,
        hintStyle: TextStyle(fontSize: 14, color: Colors.black),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(16),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(16),
        ),
        enabledBorder: buildOutlineBorder(),
        focusedBorder: buildOutlineBorder().copyWith(
          borderSide: BorderSide(
            color: const Color.fromARGB(255, 212, 210, 210),
          ),
        ),
      ),
    );
  }

  OutlineInputBorder buildOutlineBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    );
  }
}
