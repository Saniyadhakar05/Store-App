import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:store_app/widgets/app_state.dart';
import 'package:store_app/widgets/gridview_home.dart';

class ProductsHome extends StatelessWidget {
  const ProductsHome({super.key,});
 
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Consumer<AppState>(
        builder: (context, value, child) {
          final product = value.getProducts;
          return  GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.75,),
                    padding: const EdgeInsets.all(8),
                    itemCount: product.length,
                    itemBuilder:(context, index) {
                      return GridviewHome(icecream: product[index]);
        },
      );
        },
      ),
    );
  }
}
