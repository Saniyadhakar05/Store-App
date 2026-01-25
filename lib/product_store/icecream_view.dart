import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:store_app/widgets/app_state.dart';
import 'package:store_app/widgets/products_item.dart';

class IcecreamView extends StatelessWidget {
  const IcecreamView({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child:  Consumer<AppState>(
              builder: (context, value, child){
                final product = value.getProducts;
                return ListView.builder(
                  itemCount: product.length,
                  itemBuilder: (context, index){
                    return ProductsItem(icecream: product[index]);
                },);
              },
              ),
    );
    
  }
}
