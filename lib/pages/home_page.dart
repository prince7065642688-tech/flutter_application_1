// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/utlis/themes.dart' show MyTheme;
import 'package:velocity_x/velocity_x.dart';
import 'package:flutter_application_1/utlis/themes.dart';
import '/utlis/modals/catalogs.dart';
import 'package:flutter_application_1/home-widgets/catalog_header.dart';
import '/utlis/routes.dart';
import '/utlis/routes.dart';
import 'package:flutter_application_1/home-widgets/catalog_list.dart';
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    await Future.delayed(Duration(seconds: 3));
    var catalogJson = await rootBundle.loadString("assets/files/data.json");

    var decodedData = jsonDecode(catalogJson);
    final productsdata = decodedData["Products"];

    ModalItems.items = List.from(
      productsdata,
    ).map<Item>((item) => Item.fromMap(item)).toList();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, MyRoutes.cartRoute),
        backgroundColor: MyTheme.darkBlusihcolor,
        child: Icon(CupertinoIcons.cart).iconColor(Colors.white),
        
      ),
      backgroundColor: MyTheme.creamColor,
      body: SafeArea(
        child: Container(
          padding: Vx.m32,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CatalogHeader(),
              if (ModalItems.items.isNotEmpty)
                CatalogList().py(12).expand()
              else
                CircularProgressIndicator().centered().py16().expand()
            ],
          ),
        ),
      ),
    );
  }
}


