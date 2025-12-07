import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateAccountController extends GetxController{
  int selectButton =0;

  RxBool isSecured = RxBool(true);
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
}