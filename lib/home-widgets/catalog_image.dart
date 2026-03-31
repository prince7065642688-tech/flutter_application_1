import 'package:flutter/material.dart';
// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:velocity_x/velocity_x.dart';



class CatalogImage extends StatelessWidget {
  const CatalogImage({
    super.key,
    required this.image,
  });
  final String image;
  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image
    ).box.p8.rounded.color(context.canvasColor).make().p16().w40(context);
  }
}
