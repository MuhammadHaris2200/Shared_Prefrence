import 'package:flutter/material.dart';
import 'package:shared_preference_real/home_page.dart';
import 'package:shared_preference_real/splash_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SaveData extends StatefulWidget {
  const SaveData({super.key});

  @override
  State<SaveData> createState() => _SaveDataState();
}

class _SaveDataState extends State<SaveData> {
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passController = TextEditingController();
  var KeyLogin = "login";

  login(String email, String password)async{
    if(email.isEmpty || password.isEmpty){
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: Colors.yellowAccent,
          title: Center(
            child: Text("Error",
            style: TextStyle(fontWeight: FontWeight.w900,),),
          ),
          content: Text("Enter Required Fields",
          style: TextStyle(fontWeight: FontWeight.w500,
          fontSize: 20),),
          actions: [
            TextButton(onPressed: (){
              Navigator.pop(context);
            }, child: Text("OK",
              style: TextStyle(fontWeight: FontWeight.bold),))
          ],
        ),
      );
      return;
    }else{
      var prefs = await SharedPreferences.getInstance();
      prefs.setBool(KeyLogin, true);

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomePage(),));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("SAVE DATA", style: TextStyle(fontWeight: FontWeight.w900)),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                hintText: "Enter Your Email",
                labelText: "Email",
                suffixIcon: Icon(Icons.mail),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.black,width: 3)
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
            ),
            SizedBox(height: 10,),
            TextField(
              controller: _passController,
              obscureText: true,
              decoration: InputDecoration(
                suffixIcon: Icon(Icons.password),
                hintText: "Enter Your Password",
                  labelText: "Password",
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.black,width: 3)
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20)
                  )
              ),
            ),
            SizedBox(height: 30,),
            ElevatedButton(onPressed: (){
              login(_emailController.text.toString(), _passController.text.toString());
            },
                child: Text("Login",
                style: TextStyle(fontWeight: FontWeight.w900),)),
          ],
        ),
      ),
    );
  }
}
