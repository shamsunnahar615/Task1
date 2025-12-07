
import 'package:get/get.dart';
import 'package:task1/View/Screen/Home/home.dart';

import '../../View/Screen/CreateAccount/create_account.dart';
import '../../View/Screen/LoginScreen/login_screen.dart';




class AppRoute {
  ///==================== Initial Routes ====================
  static const String loginScreen = "/loginScreen";
  static const String createAccount = "/createAccount";
  static const String home = "/home";

  static List<GetPage> routes = [
    ///==================== Authentication  Routes ====================

    GetPage(name: loginScreen, page: () => const LoginScreen()),
    GetPage(name: createAccount, page: () => const CreateAccount()),
    GetPage(name: home, page: () => const Home()),

  ];
}