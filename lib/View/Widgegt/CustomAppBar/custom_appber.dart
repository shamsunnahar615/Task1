import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../Utils/AppImg/app_img.dart';

class CustomAppber extends StatelessWidget {
  const CustomAppber({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 233.h,
      width: double.maxFinite,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(20.r),
          bottomLeft: Radius.circular(20.r),
        ),
        color: Color(0xff023F86),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image(
            image: AssetImage(AppImages.learnovaLogo),
            height:100.h,
            width: 110.w,
          ),
          SizedBox(height: 8.h),
          Text(
            "Learnova",
            style: TextStyle(
              fontSize: 30.sp,
              fontFamily: "WorkSans",
              fontWeight: FontWeight.w600,
              height: 1.0,
              letterSpacing: 0,
              color: Color(0xffFFFFFF),
            ),
          ),
        ],
      ),
    );

  }
}
