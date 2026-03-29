// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_application_1/widgets/item_widgets.dart';

import '/utlis/modals/catalogs.dart';
import '/widgets/drawer.dart';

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
      appBar: AppBar(
        title: Text(
          "Catalog App",
          textAlign: TextAlign.center,
          textScaler: TextScaler.linear(1.5),
          style: TextStyle(
            color: const Color.fromARGB(115, 0, 0, 0),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: (ModalItems.items.isNotEmpty)
            ? GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 17,
                  crossAxisSpacing: 14
                ),
                itemBuilder: (context, index) {
                  final item = ModalItems.items[index];
                  return Card(
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    child: GridTile(child: Image.asset(item.imageurl),
                      header: Container(
                        padding: EdgeInsets.all(13),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 101, 17, 247),
                        ),
                        child: Text(item.name,style: TextStyle(color: const Color.fromARGB(137, 203, 202, 202)),)
                        
                        ),
                        
                      footer: Container(
                        padding: EdgeInsets.all(13),
                        decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 101, 17, 247),
                        ),
                        child: Text(
                          item.desc,
                          style: TextStyle(
                            color: Colors.white,

                          ),
                           
                        )
                        
                        ),
                      
                    )
                    );
                },
                itemCount: ModalItems.items.length,
              )
            : Center(child: CircularProgressIndicator()),
      ),

      drawer: MyDrawer(),
    );
  }
}
