import 'package:flutter/material.dart';
import '/utlis/modals/catalogs.dart';

class ItemWidgets extends StatelessWidget {
  // const ItemWidgets({super.key});

  final Item items;

  const ItemWidgets({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        
        onTap: () {
          print("${items.name} is pressed...");
        },
        leading: Image.asset(items.imageurl),
        title: Text(items.name),

        subtitle: Text(items.desc),
        trailing: Text(
          "\$${items.price.toString()}",
          textScaler: TextScaler.linear(1.5),
          style: TextStyle(
            color: const Color.fromARGB(255, 2, 2, 2),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
