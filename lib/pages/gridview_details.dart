import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:store_app/services/badge_service.dart';
import 'package:store_app/widgets/app_state.dart';
import 'package:store_app/widgets/icecream_model.dart';
import 'package:velocity_x/velocity_x.dart';

class GridviewDetails extends StatelessWidget {
  const GridviewDetails({super.key, required this.icecreams});
  final Icecreams icecreams;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Expanded(
            child: Image.network(
              icecreams.image!,
              fit: BoxFit.fitWidth,
            ),
          ),
          Expanded(
            child: VxArc(
              height: 20,
              arcType: VxArcType.convey,
              edge: VxEdge.top,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    icecreams.name!.text.bold.xl2.make(),
                    20.heightBox,
                    '${icecreams.description!}'.text.make(),
                    10.heightBox,
                    'Flavour:  ${icecreams.flavour!}.'
                        .text
                        .make()
                        .objectTopLeft(),
                    10.heightBox,
                    'Toppings:  ${icecreams.toppings!}.'
                        .text
                        .make()
                        .objectTopLeft(),
                    10.heightBox,
                    'Ingredients:  ${icecreams.ingredients!}.'
                        .text
                        .make()
                        .objectTopLeft()
                        .expand(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Buying not supported yet.'),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              backgroundColor: Colors.white70,
                            ),
                            child: 'Buy at ₹${icecreams.price}'
                                .text
                                .bold
                                .black
                                .xl
                                .make(),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Addmutation(ice: icecreams);
                              Provider.of<AppState>(context, listen: false)
                                  .addProductsNotify(icecreams.id);
                              VxToast.show(
                                context,
                                msg: 'Added to Cart',
                                position: VxToastPosition.bottom,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              backgroundColor: Colors.white70,
                            ),
                            child: 'Add to Cart'.text.bold.black.xl.make(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
