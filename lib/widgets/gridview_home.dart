import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:store_app/pages/gridview_details.dart';
import 'package:store_app/widgets/icecream_model.dart';

class GridviewHome extends StatelessWidget {
  final Icecreams icecream;
  const GridviewHome({super.key, required this.icecream});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () =>
          Navigator.of(context).push(MaterialPageRoute<GridviewDetails>(
              builder: (BuildContext context) => GridviewDetails(
                    icecreams: icecream,
                  ))),
      child: Card(
        elevation: 4,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: SizedBox(
                height: MediaQuery.of(context).size.height / 8,
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(5),
                  child: CachedNetworkImage(
                    imageUrl: icecream.image!,
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        const CircularProgressIndicator(),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                  ),
                ),
              ),
            ),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 5, right: 5),
                  child: Text(
                    '${icecream.description}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      // fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Buy',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.brown,
                          fontSize: 17,
                        ),
                      ),
                      Text(
                        '₹${icecream.price}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.brown,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                )
                // Text(icecream.toppings!.join(', ')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
