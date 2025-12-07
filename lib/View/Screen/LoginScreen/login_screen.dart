import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../Core/AppRoute/app_route.dart';
import '../../Widgegt/CustomAppBar/custom_appber.dart';
import '../../Widgegt/CustomButton/custom_button.dart';
import '../../Widgegt/CustomTextFild/custom_text_fild.dart';
import '../../Widgegt/TabBar/tavbat.dart';
import 'LoginController.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  //==========================FormKey=====================================
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: GetBuilder<LoginController>(
        builder: (controller) {
          return Scaffold(
            body: Column(
              children: [
                CustomAppber(),
                SizedBox(height: 29.h),
                Text(
                  "Log In",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: "WorkSans",
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0,
                    color: Color(0xff1F1F1F),
                  ),
                ),
                //========================TabBar=============================
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 104, vertical: 16),
                  child: CustomTab(
                    tabs: [
                      Tab(text: "Student"),
                      Tab(text: "Teacher"),
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    //====================================List.generate use===================================
                    children: List.generate(2, (index) {
                      return SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Padding(
                          padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                          child: Form(
                            //========================_formKey=============================
                            key: _formKey,
                            child: Center(
                              child: Column(
                                // mainAxisAlignment:MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Email",
                                    style: TextStyle(
                                      fontFamily: "WorkSans",
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400,
                                      letterSpacing: 0,
                                      color: Color(0xff737373),
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  CostomFromField(
                                    controller: controller.email,
                                    hintText: "Email",
                                    validator: (String? value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return 'Write your Email';
                                      }
                                      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                                          .hasMatch(value)) {
                                        return "Enter a valid email";
                                      }
                                      return null;
                                    },
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    "Password",
                                    style: TextStyle(
                                      fontFamily: "WorkSans",
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400,
                                      letterSpacing: 0,
                                      color: Color(0xff737373),
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  Obx(
                                    () => CostomFromField(
                                      controller: controller.password,
                                      hintText: " Enter your password",
                                      isSecured: controller.isSecured.value,
                                      suffixIcon: IconButton(
                                        onPressed: () {
                                          controller.isSecured.value =
                                              !controller.isSecured.value;
                                        },
                                        icon: Icon(
                                          controller.isSecured.value == true
                                              ? Icons.visibility_off
                                              : Icons.visibility,
                                        ),
                                      ),
                                      //========================validator and password chack======================
                                      validator: (String? value) {
                                        if (value == null ||
                                            value.trim().isEmpty) {
                                          return 'Write your password';
                                        }
                                        if (value.length < 6) {
                                          return "Password must be at least 6 characters";
                                        }

                                        if (!RegExp(r'[A-Z]').hasMatch(value)) {
                                          return "Password must contain at least 1 uppercase letter";
                                        }

                                        if (!RegExp(r'[0-9]').hasMatch(value)) {
                                          return "Password must contain at least 1 number";
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton(
                                      onPressed: () {},
                                      child: Text(
                                        "Forgot password?",
                                        style: TextStyle(
                                          fontFamily: "WorkSans",
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          // height: 20 ,
                                          letterSpacing: 0,
                                          color: Color(0xff008DE7),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 16.h),
                                  CustomButton(
                                    height: 56.h,
                                    width: double.maxFinite,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16.r),
                                      border: Border.all(color:controller.selectButton == 0
                                          ? Color(0xff1153A0)
                                          : Color(0xffF1F4F8),),
                                      color: controller.selectButton == 0
                                          ? Color(0xff1153A0)
                                          : Color(0xffF1F4F8),
                                    ),
                                    text: "Log in",
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      color: controller.selectButton == 0
                                          ? Color(0xffFFFFFF)
                                          : Color(0xff000000),
                                    ),

                                    onTap: () {
                                      controller.selectButton = 0;
                                      controller.update();
                                      if (_formKey.currentState!.validate()) {
                                        Get.toNamed(AppRoute.createAccount);
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text("Login Successfully!"),
                                            // backgroundColor: Colors.green,
                                            duration: Duration(seconds: 3),
                                            behavior: SnackBarBehavior.floating,
                                          ),
                                        );
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text("login field."),
                                            backgroundColor: Colors.red,
                                            duration: Duration(seconds: 3),
                                            behavior: SnackBarBehavior.floating,
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                  SizedBox(height: 16.h),
                                  CustomButton(
                                    height: 56.h,
                                    width: double.maxFinite,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16.r),
                                       border: Border.all(color:controller.selectButton == 1
                                           ? Color(0xff1153A0)
                                           : Color(0xffF1F4F8),),
                                      color: controller.selectButton == 1
                                          ? Color(0xff1153A0)
                                          : Color(0xffF1F4F8),
                                    ),
                                    text: "Login with Google",
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      color: controller.selectButton == 1
                                          ? Color(0xffFFFFFF)
                                          : Color(0xff000000),
                                    ),

                                    onTap: () {
                                      controller.selectButton = 1;
                                      controller.update();
                                    },
                                  ),
                                  SizedBox(height: 16.h),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "New to Learnova?",
                                        style: TextStyle(
                                          fontFamily: "WorkSans",
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                          letterSpacing: 0,
                                          color: Color(0xff1F1F1F),
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          Get.toNamed(AppRoute.createAccount);
                                        },
                                        child: Text(
                                          "Create an Account",
                                          style: TextStyle(
                                            fontFamily: "WorkSans",
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                            letterSpacing: 0,
                                            color: Color(0xff008DE7),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
