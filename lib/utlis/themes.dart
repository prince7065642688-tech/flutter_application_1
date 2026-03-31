import 'package:flutter/material.dart';

class MyTheme {
  static ThemeData lightTheme() => ThemeData(
        primarySwatch: Colors.deepPurple,
        canvasColor: const Color.fromARGB(255, 24, 30, 40),
        cardColor: Colors.black,
        appBarTheme: const AppBarTheme(
          elevation: 0.0,
          iconTheme: IconThemeData(
            color: Color.fromARGB(255, 14, 255, 22),
          ),
        ),
      );

  static ThemeData darkTheme() => ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.deepPurple,
        canvasColor: darkCreamColor,
        cardColor: darkCreamColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0.0,
          iconTheme: IconThemeData(
            color: Color.fromARGB(255, 14, 255, 22),
          ),
        ),
      );

  static const Color creamColor = Color(0xfff5f5f5);
  static const Color darkCreamColor = Color.fromARGB(147, 10, 7, 7);
  static const Color darkBlusihcolor = Color(0xff403b58);
  static const Color lightBlusihcolor = Color.fromARGB(255, 118, 100, 207);
}