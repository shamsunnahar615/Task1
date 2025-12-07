import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../Core/AppRoute/app_route.dart';
import '../../Widgegt/CustomAppBar/custom_appber.dart';
import '../../Widgegt/CustomButton/custom_button.dart';
import '../../Widgegt/CustomTextFild/custom_text_fild.dart';
import '../../Widgegt/TabBar/tavbat.dart';
import 'CreateAccountControllrt/create_account_controller.dart';

class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length:2,
      child: GetBuilder<CreateAccountController>(
        builder: (controller) {
          return Scaffold(
            body:Column(
              children: [
                CustomAppber(),
                SizedBox(height:33.h),
                Text(
                  "Create Account",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: "WorkSans",
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0,
                    color: Color(0xff1F1F1F),
                  ),
                ),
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
                            key: _formKey,
                            child: Center(
                              child: Column(
                                // mainAxisAlignment:MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Name",
                                    style: TextStyle(
                                      fontFamily: "WorkSans",
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                      letterSpacing: 0,
                                      color: Color(0xff737373),
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  CostomFromField(
                                    controller: controller.name,
                                    hintText: "Name",
                                    validator: (String? value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return 'Write your Product image';
                                      }
                                      return null;
                                    },
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    "Email",
                                    style: TextStyle(
                                      fontFamily: "WorkSans",
                                      fontSize: 14.sp,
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
                                        return 'Write your Product image';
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
                                      fontSize: 14.sp,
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
                                  Text(
                                    " Confirm Password",
                                    style: TextStyle(
                                      fontFamily: "WorkSans",
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                      letterSpacing: 0,
                                      color: Color(0xff737373),
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  Obx(
                                        () => CostomFromField(
                                      controller: controller.confirmPassword,
                                      hintText: " Enter your Confirm password",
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
                                          return 'Write your Confirm password';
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
                                        if (value != controller.password.text) {
                                          return "Password does not match";
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  SizedBox(height: 16.h),
                                  CustomButton(
                                    height: 56,
                                    width: double.maxFinite,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),

                                      color: controller.selectButton == 0
                                          ? Color(0xff1153A0)
                                          : Color(0xffF1F4F8),
                                    ),
                                    text: "Create Account",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w500,
                                      color: controller.selectButton == 0
                                          ? Color(0xffFFFFFF)
                                          : Color(0xff000000),
                                    ),

                                    onTap: () {
                                      controller.selectButton = 0;
                                      controller.update();
                                      if (_formKey.currentState!.validate()) {
                                        Get.toNamed(AppRoute.home);
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text("Account Created Successfully!"),
                                           // backgroundColor: Colors.green,
                                            duration: Duration(seconds: 3),
                                            behavior: SnackBarBehavior.floating,
                                          ),
                                        );
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text("Please fill all fields correctly."),
                                            backgroundColor: Colors.red,
                                            duration: Duration(seconds: 3),
                                            behavior: SnackBarBehavior.floating,
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                  SizedBox(height: 16.h),
                                  Row(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Already have an account?",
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
                                          Get.back();
                                        },
                                        child: Text(
                                          "Log In",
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
        }
      ),
    );
  }
}
