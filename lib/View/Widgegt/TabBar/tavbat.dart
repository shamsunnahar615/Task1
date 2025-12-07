import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTab extends StatelessWidget {
  final List<Widget> tabs;
  CustomTab({super.key, required this.tabs});

  @override
  Widget build(BuildContext context) {
    return TabBar(
      //==============================labelStyle is tabBar=========================
      labelStyle: TextStyle(
        fontFamily: "WorkSans",
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: 0,
      ),
      //=======================unselectedLabelStyle=====================
      unselectedLabelStyle: TextStyle(
        fontFamily: "WorkSans",
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: 0,
        color: Color(0xff727477),
      ),
     labelColor: Color(0xff023F86),
      unselectedLabelColor: Color(0xff727477),
      tabs: tabs,
    );
  }
}
