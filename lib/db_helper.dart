import 'package:firebase/home_screen.dart';
import 'package:firebase/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class DbHelper {
  FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  register(String email, String password, BuildContext context) async {
    try {
      final credential = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
      ScaffoldMessenger.of(context,).showSnackBar(SnackBar(content: Text("Register successfully")));
    } on FirebaseAuthException catch (e) {
      if (e.code == 'Weak password') {
        print("The password provided is too weak");
      } else if (e.code == 'The password provided is too weak') {
        print(" the account already exists for that email");
      }
    } catch (e) {
      print(e);
    }
  }

  login(String email, String password,BuildContext context) async {
    try {
      final credential = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
      ScaffoldMessenger.of(context,).showSnackBar(SnackBar(content: Text("Register successfully")));

    } on FirebaseAuthException catch(e){
      if(e.code=="user-not-found"){
        print("No user found for that email");
      }
      else if(e.code=="wrong-password"){
        print("Wrong password provided for that user");
      }
    }
    catch (e) {
      print(e);
    }
  }
}
