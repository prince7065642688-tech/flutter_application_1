import 'package:flutter/material.dart';
import 'home_page.dart';
import 'loginpage.dart';
import 'utlis/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    themeMode: ThemeMode.light,
    darkTheme: ThemeData(
      brightness: Brightness.dark
    ),
      routes: {
        "/" : (context) => LoginPage(),
        MyRoutes.homeRoutes : (context) => Homepage(),
        MyRoutes.loginRoutes : (context) => LoginPage(),
      },
    );
  }
}

