import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController{
  int selectButton =0;

  RxBool isSecured = RxBool(true);
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  
}