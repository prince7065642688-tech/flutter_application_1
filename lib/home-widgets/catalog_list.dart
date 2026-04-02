import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/widgets/home_detail_pages.dart';
// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'catalog_items.dart';
import '/utlis/modals/catalogs.dart';


class CatalogList extends StatelessWidget {
  const CatalogList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: ModalItems.items.length,
      itemBuilder: (context, index) {
        final catalog = ModalItems.items[index];
        return InkWell(
          onTap: () => Navigator.push(
            context, MaterialPageRoute(
              builder: (context)=>HomeDetailPages(catalog: catalog)
              )
              
              ),
          child: CatalogItems(catalog: catalog),
          );
      },
      
    );
  }
}