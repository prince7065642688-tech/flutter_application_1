

import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:flutter_application_1/utlis/themes.dart';
import 'catalog_image.dart';
import '/utlis/modals/catalogs.dart';

class CatalogItems extends StatelessWidget {
  final Item catalog;

  const CatalogItems({super.key, required this.catalog});

  @override
  Widget build(BuildContext context) {
    return VxBox(
      child: Row(
        children: [
          CatalogImage(image: catalog.imageurl),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                catalog.name.text.color(MyTheme.darkBlusihcolor).bold.xl.make(),
                catalog.desc.text
                    .textStyle(context.captionStyle)
                    .color(MyTheme.darkBlusihcolor)
                    .bold
                    .xl
                    .make(),

                OverflowBar(
                  alignment: MainAxisAlignment.spaceAround,
                  children: [
                    "\$${catalog.price}".text.bold.xl2
                        .color(MyTheme.darkBlusihcolor)
                        .make(),
                    ElevatedButton(
                      onPressed: () {},
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(
                          MyTheme.darkBlusihcolor,
                        ),
                        shape: WidgetStatePropertyAll(StadiumBorder()),
                        padding: WidgetStatePropertyAll(EdgeInsets.all(9)),
                      ),

                      child: "Add Cart".text.bold.xl
                          .color(const Color.fromARGB(255, 60, 219, 113))
                          .make(),
                    ).p(5),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ).color(context.cardColor).roundedLg.square(170).make().py16();
  }
}

// chose life over work life is abt to enjoy and enjoy 
// this is not meant for work or harwork 
//to satsify our greed and greed of few individuals 
// we have to work and responsibily play a critical role over here tooo..........