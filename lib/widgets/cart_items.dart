import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:store_app/services/badge_service.dart';
// import 'package:provider/provider.dart';
// import 'package:store_app/widgets/app_state.dart';
import 'package:store_app/widgets/icecream_model.dart';
import 'package:velocity_x/velocity_x.dart';

class CartItems extends StatelessWidget {
  const CartItems({required this.icecream, required this.quantity, super.key});
  final Icecreams icecream;
  final int quantity;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: CachedNetworkImageProvider(icecream.image!),
        ),
        title: Text(
          icecream.flavour!,
        ),
        // ignore: lines_longer_than_80_chars
        subtitle: '${quantity > 1 ? '$quantity x ' : ''} ₨ ${icecream.price!}'
            .text
            .make(),
        trailing: 'Rs ${icecream.price! * quantity}'.text.lg.make(),
      ),
    );
  }
}

class RemoveCart extends StatelessWidget {
  const RemoveCart({required this.icecream, required this.quantity, super.key});
  final Icecreams icecream;
  final int quantity;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.cancel_outlined),
      title: '${icecream.flavour} ${quantity > 1 ? '($quantity)' : ''}'
          .text
          .make(),
      trailing: IconButton(
        onPressed: () {
          Removemutation(ice: icecream);
        },
        icon: const Icon(Icons.remove_circle_outline_outlined),
      ),
    );
  }
}
