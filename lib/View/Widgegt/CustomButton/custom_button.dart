
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  void Function()? onTap;
  String?text;
  double? height;
  double? width;
  TextStyle? style;
  Decoration?decoration;


  CustomButton({super.key,this.text,this.height,this.width,this.onTap,this.style,this.decoration});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:onTap ,
      child: Container(
        padding:EdgeInsets.symmetric(horizontal:25.w),
        alignment:Alignment.center,
        height:height,
        width:width,
        decoration:decoration,
        child: Text(text ?? "", style: style ?? TextStyle()),
      ),
    );
  }
}
