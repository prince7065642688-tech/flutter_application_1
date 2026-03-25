import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(   // ✅ FIX
      home: Scaffold(     // ✅ FIX
        body: Center(
          child: Container(
            child: Text("HELLO"),
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(MyApp());   // ✅ FIX
}