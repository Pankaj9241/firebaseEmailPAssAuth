import 'package:firebase/db_helper.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController emailC=TextEditingController();
  TextEditingController passC=TextEditingController();
  DbHelper dbHelper=DbHelper();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("RegisterScreen"),backgroundColor: Colors.teal,),
      body: Column(
        children: [
          TextField(controller: emailC,decoration: InputDecoration(labelText: "Enter Email",border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
          TextField(controller: passC,decoration: InputDecoration(labelText: "Enter Password",border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
          ElevatedButton(onPressed: () {
            dbHelper.register(emailC.text.trim(), passC.text.trim(), context);

          }, child: Text("Register"))
        ],

      ),
    );
  }
}
