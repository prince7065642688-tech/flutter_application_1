import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/widgets/cart.dart';

class ModalItems {
  static final catModel = ModalItems._internal();
  ModalItems._internal();
  factory ModalItems() => catModel;
  static List<Item> items = [];

  // get element by id==>
  Item getById(int id) => items.firstWhere((element) => element.id == id);

  // get element by position

  Item getByPosition(int pos) => items[pos];
}

class Item {
  final int id;
  final String name;
  final String desc;
  final num price;
  final String color;
  final String imageurl;

  Item({
    required this.id,
    required this.name,
    required this.desc,
    required this.price,
    required this.color,
    required this.imageurl,
  });
  factory Item.fromMap(Map<dynamic, dynamic> map) {
    return Item(
      id: map["id"],
      name: map["name"],
      desc: map["desc"],
      price: map["price"],
      color: map["color"],
      imageurl: map["imageurl"],
    );
  }

  Map<dynamic, dynamic> toMap() => {
    "id": id,
    "name": name,
    "desc": desc,
    "price": price,
    "color": color,
    "imageurl": imageurl,
  };
}
