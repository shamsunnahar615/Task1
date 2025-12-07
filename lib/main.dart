import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'Core/AppRoute/app_route.dart';
import 'Core/Dependency/dependency.dart';

void main() {
  //====================DependencyInjection================

  DependencyInjection di =DependencyInjection();
  di.dependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(430, 883),
        child:GetMaterialApp(
          debugShowCheckedModeBanner:false,
          defaultTransition: Transition.fadeIn,
          transitionDuration: const Duration(milliseconds: 200),
          initialRoute:AppRoute.loginScreen,
          navigatorKey: Get.key,
          getPages:AppRoute.routes,
        )
    );
  }
}


