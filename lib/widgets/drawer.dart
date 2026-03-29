import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  // const MyDrawer({super.key});
  dynamic imageurl = "assets/images/idkyubro.png";

  MyDrawer({super.key});
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.deepPurple,
        child: ListView(
          children: [
            DrawerHeader(
              padding: EdgeInsets.zero,
              child: UserAccountsDrawerHeader(
                margin: EdgeInsets.zero,
                accountName: Text("RoroEu"),
                decoration: BoxDecoration(
                  color:Colors.deepPurple,
                ),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: AssetImage(imageurl),
                ),
                accountEmail: Text("roroeu108@email.com"),
              ),
            ),
            ListTile(
              leading: Icon(
                CupertinoIcons.home,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
              title: Text(
                "Home",
                textScaler: TextScaler.linear(1.3),
                style: TextStyle(
                  color: const Color.fromARGB(255, 226, 255, 62),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListTile(
              leading: Icon(
                CupertinoIcons.profile_circled,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
              title: Text(
                "Email us!!!",
                textScaler: TextScaler.linear(1.3),
                style: TextStyle(
                  color: const Color.fromARGB(255, 226, 255, 62),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListTile(
              leading: Icon(
                CupertinoIcons.game_controller,
                color: const Color.fromARGB(255, 192, 242, 27),
                fontWeight: FontWeight.bold,
              ),
              title: Text(
                "About us",
                textScaler: TextScaler.linear(1.3),
                style: TextStyle(
                  color: const Color.fromARGB(255, 255, 142, 62),
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
