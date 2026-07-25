import 'package:firebase/db_helper.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailC=TextEditingController();
  TextEditingController passC=TextEditingController();
  DbHelper dbHelper=DbHelper();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("LoginScreen"),backgroundColor: Colors.teal,),
      body: Column(
        children: [
          TextField(controller: emailC,decoration: InputDecoration(labelText: "Enter Email",border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
          TextField(controller: passC,decoration: InputDecoration(labelText: "Enter Password",border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
          ElevatedButton(onPressed: () {
            dbHelper.login(emailC.text.trim(), passC.text.trim());

          }, child: Text("Login"))
        ],

      ),

    );
  }
}
