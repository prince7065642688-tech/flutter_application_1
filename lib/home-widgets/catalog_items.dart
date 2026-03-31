// ignore_for_file: public_member_api_docs, sort_constructors_first


import 'package:flutter/material.dart';

import 'package:velocity_x/velocity_x.dart';

import 'package:flutter_application_1/utlis/themes.dart';

import 'catalog_image.dart';

import '/utlis/modals/catalogs.dart';


class CatalogItems extends StatelessWidget {
  final Item catalog;

  // ignore: use_super_parameters
  const CatalogItems({Key? key, required this.catalog}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return VxBox(
      child: Row(
        children: [
         Hero(
          tag: catalog.name.toString(),
          child: CatalogImage(image: catalog.imageurl)
          ),
         Expanded(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            catalog.name.text.color(MyTheme.darkBlusihcolor).bold.xl.make(),
            catalog.desc.text.textStyle(context.captionStyle).color(MyTheme.darkBlusihcolor).bold.xl.make(),

            
            OverflowBar(
              
              

              alignment: MainAxisAlignment.spaceAround,
              
              children: [
                "\$${catalog.price}".text.bold.xl2.color(MyTheme.darkBlusihcolor).make(),
                ElevatedButton(onPressed: (){}, 
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(MyTheme.darkBlusihcolor),
                  shape: WidgetStatePropertyAll(StadiumBorder()),
                  padding: WidgetStatePropertyAll(EdgeInsets.all(9)),
                ),
              
                child: "Add Cart".text.bold.xl.color(const Color.fromARGB(255, 244, 247, 245)).make(),
                ).p(5)
              ],
            )
          ],
         )
         )
        ],
      ),
    ).color(context.cardColor).roundedLg.square(170).make().py16();
  }
}