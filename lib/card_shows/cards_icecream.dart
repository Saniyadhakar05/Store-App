// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:store_app/card_shows/icecreamdata.dart';
import 'package:store_app/widgets/products_home.dart';

// import 'package:store_app/card_shows/icecreamdetails.dart';
import 'package:velocity_x/velocity_x.dart';
// ignore: must_be_immutable
class CardsIcecream extends StatelessWidget {
  // Map<String,dynamic>? icedata;
  
  // ignore: prefer_const_constructors_in_immutables
  CardsIcecream({super.key});
  
  // @override
  // void initState() {
  //   super.initState();
  //   loadicecream();
  // }
 Future<List<Icecream>> loadicecream() async {
  final ice = await rootBundle.loadString('assets/card_icecream.json');
  final decoded = jsonDecode(ice) as Map<String, dynamic>;
  final icecreamData = IcecreamData.fromJson(decoded);
  return icecreamData.icecreams;
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                'Icecreams'.text.xl4.bold.make(),
                'Sweet dreams made of icecream.'.text.make(),
                10.heightBox,
                   Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height*0.28,
                        child: FutureBuilder<List<Icecream>>(
                                future: loadicecream(),
                                builder: (context, snapshot) {
                              
                                        if (snapshot.connectionState == ConnectionState.waiting) {
                                          return const Center(
                              child: CircularProgressIndicator.adaptive(),
                                          );
                                        }
                              
                                        if (!snapshot.hasData || snapshot.data!.isEmpty) {
                                          return const Text('No icecreams found');
                                        }
                              
                                        final icecreams = snapshot.data!;
                                        return SizedBox(
                                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                                   IcecreamCard(icecreams: icecreams,
                                  ),
                                ],),
                                        );
                                          },),
                      ),
                    ],),
                    'Suggested For You'.text.bold.size(20).make(),
                     7.heightBox,
                    const ProductsHome(),
              ],),
      ),
      ),
    );
  }
}

class IcecreamCard extends StatelessWidget {
  const IcecreamCard({
    Key? key,
    this.icecreams,
  }) : super(key: key);

  final List<Icecream>? icecreams;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width,
      height: MediaQuery.sizeOf(context).height*0.28,
      child: VxSwiper.builder(
        itemCount: icecreams!.length,
        autoPlay: true,
        enlargeCenterPage: true,
        viewportFraction: 0.85,
        enableInfiniteScroll: true,
        itemBuilder: (context, index) {
        final icecreamData = icecreams![index];
        return Card(
                  color: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ClipRRect( borderRadius: BorderRadiusGeometry.circular(10),
                        child: Image.network(icecreamData.image,fit: BoxFit.cover,)), 
                    ],
                  )
                );
              },
            ),
          ); 
      }
}
