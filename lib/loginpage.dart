import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  // const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Center(
        child: Text("This's a login Page!!!",
        style: TextStyle(
          fontSize: 35,
          color: const Color.fromARGB(255, 56, 255, 222),
          fontWeight: FontWeight.bold,
        ),),
      ),
    );
  }
}