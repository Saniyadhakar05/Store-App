import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:store_app/services/badge_service.dart';
import 'package:store_app/widgets/app_state.dart';
import 'package:store_app/widgets/icecream_model.dart';
import 'package:velocity_x/velocity_x.dart';

class ProductsItem extends StatelessWidget {
  const ProductsItem({required this.icecream, super.key});
  final Icecreams icecream;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: CachedNetworkImageProvider(icecream.image!),
      ),
      title: Text(icecream.flavour!,
      ),
      subtitle: Text('₨ ${icecream.price!}'),
      trailing:IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () {
             Addmutation(ice: icecream);
              Provider.of<AppState>(context, listen: false)
              .addProductsNotify(icecream.id);
              VxToast.show(context, msg: 'Added to Cart',
              position: VxToastPosition.bottom,
              );
            },
            ),
          );
  }
}
