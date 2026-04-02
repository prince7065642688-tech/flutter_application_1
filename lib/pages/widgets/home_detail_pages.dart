import 'package:flutter/material.dart';
import 'package:flutter_application_1/utlis/modals/catalogs.dart';
import 'package:flutter_application_1/utlis/themes.dart';
import 'package:velocity_x/velocity_x.dart';

class HomeDetailPages extends StatelessWidget {
  final Item catalog;
  const HomeDetailPages({super.key, required this.catalog});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.canvasColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      bottomNavigationBar: Container(
        color: const Color.fromARGB(255, 236, 236, 236),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            "\$${catalog.price}".text.bold.xl3.black.make(),
            ElevatedButton(
              onPressed: () {
                // print("The item ${catalog.name} is tapped....");
                
              },
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(
                  MyTheme.darkBlusihcolor,
                ),
                shape: WidgetStatePropertyAll(StadiumBorder()),

                // padding: WidgetStatePropertyAll(EdgeInsets.all(17)),
              ),

              child: "Buy".text.bold.xl2
                  .color(const Color.fromARGB(255, 151, 244, 30))
                  .make(),
            ),
          ],
        ).py(45).px(20),
      ),
      // backgroundColor: MyTheme.creamColor,
      body: SafeArea(
        
        bottom: false,
        child: Column(
          
          children: [
            backgroundColor(const Color.fromARGB(170, 26, 24, 24)),
            Hero(
              tag: catalog.name.toString(),
              child: Image.asset(catalog.imageurl),
            ).p16(),
            Expanded(
              child: VxArc(
                edge: VxEdge.top,
                arcType: VxArcType.convey,
                height: 15.0,

                child: Container(
                  
                  color: const Color.fromARGB(255, 237, 237, 237),
                  width: context.screenWidth,
                  child: Column(
                    children: [
                      catalog.name.text
                          .color(MyTheme.darkBlusihcolor)
                          .bold
                          .xl2
                          .make(),
                      catalog.desc.text
                          .textStyle(context.captionStyle)
                          .xl3
                          .color(MyTheme.darkBlusihcolor)
                          .bold
                          .xl
                          .make(),
                          "This gadget is highly effective and suitable for those game......   lover who wants to be a Honest Berozgar although   This is out of their aukaat but emi is avialble...."
                          .text.bold.xl2.black.make().px(15).py(25),
                    ],
                  ).py(30),
                ),
              ),
            ),

            //  )
          ],
        ),
      ),
    );
  }
}
