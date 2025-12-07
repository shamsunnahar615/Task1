import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CostomFromField extends StatelessWidget {
  String? hintText;
  String? labelText;
  TextEditingController? controller;
  TextInputType? keyboardType;
  String? Function(String?)? validator;
  Widget? suffixIcon;
  Widget? prefixIcon;
  bool? isSecured;
  CostomFromField({
    super.key,
    this.hintText,
    this.labelText,
    this.controller,
    this.keyboardType,
    this.validator,
    this.suffixIcon,
    this.prefixIcon,
    this.isSecured
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText:isSecured??false,
      keyboardType: keyboardType ?? TextInputType.text,
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText ?? "",
        hintStyle: TextStyle(fontSize:12.sp, color: Color(0xff989898)),
        labelText: labelText,
        suffixIcon:suffixIcon,
        prefixIcon:prefixIcon,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xffD4DEEA)),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xffD4DEEA)),
        ),
      ),
      validator: validator,
    );
  }
}
