import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.green,
      body:Center(
        child:Text("Home",style:TextStyle(color: Color(0xffFFFFFF),fontSize:25),),
      ),
    );
  }
}
