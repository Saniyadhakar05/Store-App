// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:store_app/card_shows/icecreamdata.dart';
import 'package:velocity_x/velocity_x.dart';

class Icecreamdetails extends StatelessWidget {
  final Icecream icecream;
  const Icecreamdetails({
    required this.icecream,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(icecream.flavour),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              icecream.image,
              width: MediaQuery.sizeOf(context).width,
              fit: BoxFit.cover,
              height: 300,
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    icecream.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  '\$${icecream.price}'.text.bold.xl2.make(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(icecream.description),
                  'Toppings for you'.text.bold.xl2.make().pOnly(top: 15),
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: icecream.toppings.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        minTileHeight: 40,
                        title: Text(icecream.toppings[index]),
                      );
                    },
                  ),
                  'Ingredients'.text.bold.xl2.make(),
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: icecream.ingredients.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        minTileHeight: 40,
                        title: Text(icecream.ingredients[index]),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
