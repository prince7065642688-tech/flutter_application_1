import 'package:flutter/foundation.dart';
import 'package:flutter_application_1/utlis/modals/catalogs.dart';

class CartModel {

  static final catModel = CartModel._internal();

  cartModel._internal();

  factory ModalItems() => catModel;

  ModalItems _catalog;

  final List<int> _itemIds = [];

  ModalItems get catalog => _catalog;

  set catalog(ModalItems? newCatalog) {
    _catalog = newCatalog!;
  }

  List<Item> get items => _itemsIds.map((id) => _catalog.getById(id)).toList();

  num get totalPrice =>
      items.fold(0, (total, current) => total + current.price);

  void add(Item item) {
    _itemIds.add(item.id);
  }

  void remove(Item item) {
    _itemIds.add(item.id);
  }
}
