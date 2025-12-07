import 'package:flutter/material.dart';

class CustomContinner extends StatefulWidget {
  double? height;
  double? width;
  Decoration? decoration;
  Widget? child;
  EdgeInsetsGeometry? padding;
  CustomContinner({super.key,this.height,this.width,this.decoration,this.child,this.padding});

  @override
  State<CustomContinner> createState() => _CustomContinnerState();
}

class _CustomContinnerState extends State<CustomContinner> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding:widget.padding,
      height:widget.height ,
      width:widget.width,
      decoration:widget.decoration,
      child:widget.child ,
    );
  }
}
