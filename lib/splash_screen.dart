import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preference_real/home_page.dart';
import 'package:shared_preference_real/save_data.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  var KeyLogin = "login";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    whereToGo();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("SPLASH SCREEN",
        style: TextStyle(fontWeight: FontWeight.w900),),
        centerTitle: true,
      ),
      body: Center(
        child: Icon(Icons.account_circle,color: Colors.blue.withOpacity(0.5),size: 100,),
      ),
    );
  }

  void whereToGo() async{
    var pref = await SharedPreferences.getInstance();

    var isLoggedIn = pref.getBool(KeyLogin);

    Timer(Duration(seconds: 2),(){
      if(isLoggedIn != null){
        if(isLoggedIn){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomePage(),));
        }else{
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SaveData(),));
        }
      }else{
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SaveData(),));
      }
    });
  }
}
