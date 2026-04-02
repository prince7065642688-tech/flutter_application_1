import 'package:flutter/material.dart';
import 'package:flutter_application_1/home-widgets/cart_page.dart';
import 'package:flutter_application_1/pages/cart_page.dart';
import 'package:flutter_application_1/utlis/themes.dart';
import 'package:flutter_application_1/widgets/drawer.dart';
// import 'package:flutter_application_1/utlis/themes.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'pages/home_page.dart';
import 'pages/loginpage.dart';
import 'utlis/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.system,
      theme: MyTheme.lightTheme(context), // smjna imp hai yarrrrrrr
      debugShowCheckedModeBanner: false,
      initialRoute: MyRoutes.homeRoutes,
      routes: {
        "/": (context) => LoginPage(),
        MyRoutes.homeRoutes: (context) => Homepage(),
        MyRoutes.loginRoutes: (context) => LoginPage(),
        MyRoutes.cartRoute: (context) => CartPage(),
        MyRoutes.drawer : (context) => MyDrawer(),
      },
    );
  }
}
