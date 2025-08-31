import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("HOME PAGE",
        style: TextStyle(fontWeight: FontWeight.w900),),
        centerTitle: true,
      ),
      body: Center(
        child: Icon(Icons.home,color: Colors.blue.withOpacity(0.5),size: 100,),
      ),
    );
  }
}
