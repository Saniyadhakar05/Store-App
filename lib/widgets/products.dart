import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:store_app/services/store.dart';
import 'package:store_app/widgets/icecream_model.dart';
import 'package:velocity_x/velocity_x.dart';

class Products {
  static Future<List<Icecreams>> loadAllIcecream() async {
    final res = await rootBundle.loadString('assets/icecream.json');
    final decode = jsonDecode(res) as Map<String, dynamic>;
    final icecream = IcecreamModel.fromJson(decode);
    final store = VxState.store as Mystore;
    store.icecreams = icecream;
    store.cartModel.icecreams = icecream;
    return icecream.icecreams;
  }
}
