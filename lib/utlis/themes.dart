import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:google_fonts/google_fonts.dart';

class MyTheme {
  static ThemeData lightTheme(BuildContext context) => ThemeData(
    primarySwatch: Colors.deepPurple,
    // fontFamily: GoogleFonts.lato().fontFamily,
    appBarTheme: AppBarTheme(
      elevation: 0.0,
      // textTheme:Theme.of(context).textTheme ,
      iconTheme: IconThemeData(color: const Color.fromARGB(255, 14, 255, 22)),
    ),
  );
  static ThemeData darkTheme(BuildContext context) => ThemeData(
    //
    // yo ke hai ?
    brightness: Brightness.dark,
  );
  static Color creamColor = Color(0xfff5f5f5);
  static Color darkBlusihcolor = Color(0xff403b58);
}
