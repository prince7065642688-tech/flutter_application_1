import 'package:flutter/material.dart';
import 'package:flutter_application_1/utlis/themes.dart';
import 'package:velocity_x/velocity_x.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyTheme.creamColor,
      appBar: AppBar(
        title: "Cart".text.center.xl4.bold.color(Colors.black).make(),
      ),
      body: Column(
        children: [Placeholder().expand().p32(), Divider(), _CartTotal()],
      ),
    );
  }
}

class _CartTotal extends StatelessWidget {
  // const _CartTotal({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          "\$999".text.xl5.black.bold.make(),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: "Buyin is Not supported  RightNow".text.bold.center.make().p32(),),
              );
            },
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(
                const Color.fromARGB(255, 53, 239, 60),
              ),
              shape: WidgetStatePropertyAll(StadiumBorder()),
            ),
            child: "Buy".text.bold.center.xl2.make(),
          ).w32(context),
          30.widthBox,
        ],
      ),
    );
  }
}

class _CartList extends StatefulWidget {
  @override
  State<_CartList> createState() => _CartListState();
}

class _CartListState extends State<_CartList> {
  // const _cartList({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 5,

      itemBuilder: (context, index) => ListTile(
        leading: Icon(Icons.done),
        trailing: Icon(Icons.remove_circle),
        title: "item1".text.center.bold.xl3.make(),
      ),
    );
  }
}
